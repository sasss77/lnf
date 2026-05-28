import 'package:dartz/dartz.dart';
import 'package:lost_n_found/core/error/failures.dart';
import 'package:lost_n_found/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_n_found/features/batch/data/datasources/local/batch_local_datasource.dart';
import 'package:lost_n_found/features/batch/data/models/batch_hive_model.dart';
import 'package:lost_n_found/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_n_found/features/batch/domain/repositories/batch_repository.dart';

class BatchRepository implements IBatchRepository {
  final IBatchDatasource _datasource;

  BatchRepository({required IBatchDatasource datasource})
    : _datasource = datasource;
  @override
  Future<Either<Failures, bool>> createBatch(BatchEntity entity) async {
    try {
      // entity lai model ma convert garne
      final model = BatchHiveModel.fromEntity(entity);
      final result = await _datasource.createBatch(model);
      if (result) {
        return Right(true);
      }
      return Left(localDatabaseFailure(message: "Failed to create batch"));
    } catch (e) {
      return Left(localDatabaseFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failures, bool>> deleteBatch(String batchId) {
    // TODO: implement deleteBatch
    throw UnimplementedError();
  }

  @override
  Future<Either<Failures, List<BatchEntity>>> getAllBatches() async {
    try {
      final models = await _datasource.getAllBatches();
      final entities = BatchHiveModel.toEntityList(models);
      return Right(entities);
    } catch (e) {
      return Left(localDatabaseFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failures, BatchEntity>> getBatchById(String batchId) {
    // TODO: implement getBatchById
    throw UnimplementedError();
  }

  @override
  Future<Either<Failures, bool>> updateBatch(BatchEntity entity) {
    // TODO: implement updateBatch
    throw UnimplementedError();
  }
}
