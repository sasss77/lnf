import 'package:equatable/equatable.dart';

abstract class Failures extends Equatable {
  final String message;

  const Failures(this.message);

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}

class localDatabaseFailure extends Failures {
  localDatabaseFailure({String message = "local database operation failure"})
    : super(message);
}

class ApiFailure extends Failures {
  final int? statusCode;

  ApiFailure({
    this.statusCode,
    required String message
  }):super(message);
}
