import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_checker/constants.dart';
import 'package:id_checker/features/home/domain/entities/image_entity.dart';
import 'package:id_checker/features/home/presentation/controller/picked_image/picked_image_cubit.dart';
import 'package:id_checker/features/home/presentation/controller/picked_image/picked_image_state.dart';
import 'package:id_checker/features/home/presentation/widgets/bottom_sheet.dart';
import 'package:id_checker/features/home/presentation/widgets/data_card.dart';
import 'package:id_checker/features/home/presentation/widgets/type_selector.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        title: const Text(
          'ID checker',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        backgroundColor: kPrimaryColor,
        centerTitle: true,
      ),

      body: BlocBuilder<PickedImageCubit, PickedImageState>(
        builder: (context, state) {
          if (state is PickedImageInitial) {
            return const Center(
              child: Text(
                'Please scan your ID',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          if (state is PickedImageLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PickedImageFailure) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          }

          if (state is PickedImageSuccess) {
            return _SuccessView(document: state.document);
          }

          return const SizedBox();
        },
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SizedBox(
          width: double.infinity,
          child: FloatingActionButton.extended(
            onPressed: () => showScanBottomSheet(context),
            backgroundColor: kPrimaryColor,
            label: const Text(
              'Scan your ID',
              style: TextStyle(color: Colors.white),
            ),
            icon: const Icon(Icons.document_scanner, color: Colors.white),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class _SuccessView extends StatelessWidget {
  final ImageEntity document;

  const _SuccessView({required this.document});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TypeSelector(currentType: document.type),
          const SizedBox(height: 20),

          if (document.name != null) DataCard(image: document),
          const SizedBox(height: 20),

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(document.imageFile, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
