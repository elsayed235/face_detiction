

import 'dart:io';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_commons/google_mlkit_commons.dart';
// import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'dart:ui' as ui;

import 'main.dart';

// class LanguageTranslatorView extends StatefulWidget {
//   @override
//   State<LanguageTranslatorView> createState() => _LanguageTranslatorViewState();
// }
//
// class _LanguageTranslatorViewState extends State<LanguageTranslatorView> {
//   String? _translatedText;
//   final _controller = TextEditingController();
//   final _modelManager = OnDeviceTranslatorModelManager();
//   final _sourceLanguage = TranslateLanguage.english;
//   final _targetLanguage = TranslateLanguage.spanish;
//   late final _onDeviceTranslator = OnDeviceTranslator(
//       sourceLanguage: _sourceLanguage, targetLanguage: _targetLanguage);
//
//   @override
//   void dispose() {
//     _onDeviceTranslator.close();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('On-device Translation'),
//         ),
//         body: GestureDetector(
//           onTap: () {
//             FocusScope.of(context).unfocus();
//           },
//           child: ListView(
//             children: [
//               SizedBox(height: 30),
//               Center(
//                   child: Text('Enter text (source: ${_sourceLanguage.name})')),
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 20),
//                   decoration: BoxDecoration(
//                       border: Border.all(
//                         width: 2,
//                       )),
//                   child: TextField(
//                     controller: _controller,
//                     decoration: InputDecoration(border: InputBorder.none),
//                     maxLines: null,
//                   ),
//                 ),
//               ),
//               Center(
//                   child: Text(
//                       'Translated Text (target: ${_targetLanguage.name})')),
//               SizedBox(height: 30),
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Container(
//                     width: MediaQuery.of(context).size.width / 1.3,
//                     padding: EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                         border: Border.all(
//                           width: 2,
//                         )),
//                     child: Text(_translatedText ?? '')),
//               ),
//               SizedBox(height: 30),
//               Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//                 ElevatedButton(
//                     onPressed: _translateText, child: Text('Translate'))
//               ]),
//               SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   ElevatedButton(
//                       onPressed: _downloadSourceModel,
//                       child: Text('Download Source Model')),
//                   ElevatedButton(
//                       onPressed: _downloadTargetModel,
//                       child: Text('Download Target Model')),
//                 ],
//               ),
//               SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   ElevatedButton(
//                       onPressed: _deleteSourceModel,
//                       child: Text('Delete Source Model')),
//                   ElevatedButton(
//                       onPressed: _deleteTargetModel,
//                       child: Text('Delete Target Model')),
//                 ],
//               ),
//               SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   ElevatedButton(
//                       onPressed: _isSourceModelDownloaded,
//                       child: Text('Source Downloaded?')),
//                   ElevatedButton(
//                       onPressed: _isTargetModelDownloaded,
//                       child: Text('Target Downloaded?')),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<void> _downloadSourceModel() async {
//     Toast().show(
//         'Downloading model (${_sourceLanguage.name})...',
//         _modelManager
//             .downloadModel(_sourceLanguage.bcpCode)
//             .then((value) => value ? 'success' : 'failed'),
//         context,
//         this);
//   }
//
//   Future<void> _downloadTargetModel() async {
//     Toast().show(
//         'Downloading model (${_targetLanguage.name})...',
//         _modelManager
//             .downloadModel(_targetLanguage.bcpCode)
//             .then((value) => value ? 'success' : 'failed'),
//         context,
//         this);
//   }
//
//   Future<void> _deleteSourceModel() async {
//     Toast().show(
//         'Deleting model (${_sourceLanguage.name})...',
//         _modelManager
//             .deleteModel(_sourceLanguage.bcpCode)
//             .then((value) => value ? 'success' : 'failed'),
//         context,
//         this);
//   }
//
//   Future<void> _deleteTargetModel() async {
//     Toast().show(
//         'Deleting model (${_targetLanguage.name})...',
//         _modelManager
//             .deleteModel(_targetLanguage.bcpCode)
//             .then((value) => value ? 'success' : 'failed'),
//         context,
//         this);
//   }
//
//   Future<void> _isSourceModelDownloaded() async {
//     Toast().show(
//         'Checking if model (${_sourceLanguage.name}) is downloaded...',
//         _modelManager
//             .isModelDownloaded(_sourceLanguage.bcpCode)
//             .then((value) => value ? 'downloaded' : 'not downloaded'),
//         context,
//         this);
//   }
//
//   Future<void> _isTargetModelDownloaded() async {
//     Toast().show(
//         'Checking if model (${_targetLanguage.name}) is downloaded...',
//         _modelManager
//             .isModelDownloaded(_targetLanguage.bcpCode)
//             .then((value) => value ? 'downloaded' : 'not downloaded'),
//         context,
//         this);
//   }
//
//   Future<void> _translateText() async {
//     FocusScope.of(context).unfocus();
//     final result = await _onDeviceTranslator.translateText(_controller.text);
//     setState(() {
//       _translatedText = result;
//     });
//   }
// }


class TextRecognizerView extends StatefulWidget {
  @override
  State<TextRecognizerView> createState() => _TextRecognizerViewState();
}

class _TextRecognizerViewState extends State<TextRecognizerView> {
  final TextRecognizer _textRecognizer =
  TextRecognizer(script: TextRecognitionScript.chinese);
  bool _canProcess = true;
  bool _isBusy = false;
  CustomPaint? _customPaint;
  String? _text;

  @override
  void dispose() async {
    _canProcess = false;
    _textRecognizer.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CameraView(
      title: 'Text Detector',
      customPaint: _customPaint,
      text: _text,
      onImage: (inputImage) {
        processImage(inputImage);
      },
    );
  }

  Future<void> processImage(InputImage inputImage) async {
    if (!_canProcess) return;
    if (_isBusy) return;
    _isBusy = true;
    setState(() {
      _text = '';
    });
    final recognizedText = await _textRecognizer.processImage(inputImage);
    if (inputImage.inputImageData?.size != null &&
        inputImage.inputImageData?.imageRotation != null) {
      final painter = TextRecognizerPainter(
          recognizedText,
          inputImage.inputImageData!.size,
          inputImage.inputImageData!.imageRotation);
      _customPaint = CustomPaint(painter: painter);
    } else {
      _text = 'Recognized text:\n\n${recognizedText.text}';
      // TODO: set _customPaint to draw boundingRect on top of image
      _customPaint = null;
    }
    _isBusy = false;
    if (mounted) {
      setState(() {});
    }
  }
}

class TextRecognizerPainter extends CustomPainter {
  TextRecognizerPainter(
      this.recognizedText, this.absoluteImageSize, this.rotation);

  final RecognizedText recognizedText;
  final Size absoluteImageSize;
  final InputImageRotation rotation;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = Colors.lightGreenAccent;

    final Paint background = Paint()..color = Color(0x99000000);

    for (final textBlock in recognizedText.blocks) {
      final ParagraphBuilder builder = ParagraphBuilder(
        ParagraphStyle(
            textAlign: TextAlign.left,
            fontSize: 16,
            textDirection: TextDirection.ltr),
      );
      builder.pushStyle(
          ui.TextStyle(color: Colors.lightGreenAccent, background: background));
      builder.addText(textBlock.text);
      builder.pop();

      final left = translateX(
          textBlock.boundingBox.left, rotation, size, absoluteImageSize);
      final top = translateY(
          textBlock.boundingBox.top, rotation, size, absoluteImageSize);
      final right = translateX(
          textBlock.boundingBox.right, rotation, size, absoluteImageSize);
      final bottom = translateY(
          textBlock.boundingBox.bottom, rotation, size, absoluteImageSize);

      canvas.drawRect(
        Rect.fromLTRB(left, top, right, bottom),
        paint,
      );

      canvas.drawParagraph(
        builder.build()
          ..layout(ParagraphConstraints(
            width: right - left,
          )),
        Offset(left, top),
      );
    }
  }

  @override
  bool shouldRepaint(TextRecognizerPainter oldDelegate) {
    return oldDelegate.recognizedText != recognizedText;
  }
}

double translateX(
    double x, InputImageRotation rotation, Size size, Size absoluteImageSize) {
  switch (rotation) {
    case InputImageRotation.rotation90deg:
      return x *
          size.width /
          (Platform.isIOS ? absoluteImageSize.width : absoluteImageSize.height);
    case InputImageRotation.rotation270deg:
      return size.width -
          x *
              size.width /
              (Platform.isIOS
                  ? absoluteImageSize.width
                  : absoluteImageSize.height);
    default:
      return x * size.width / absoluteImageSize.width;
  }
}

double translateY(
    double y, InputImageRotation rotation, Size size, Size absoluteImageSize) {
  switch (rotation) {
    case InputImageRotation.rotation90deg:
    case InputImageRotation.rotation270deg:
      return y *
          size.height /
          (Platform.isIOS ? absoluteImageSize.height : absoluteImageSize.width);
    default:
      return y * size.height / absoluteImageSize.height;
  }
}


/// A text recognizer that recognizes text from a given [InputImage].
class TextRecognizer {
  static const MethodChannel _channel =
  MethodChannel('google_mlkit_text_recognizer');

  /// Configurations for the language to be detected.
  final TextRecognitionScript script;

  /// Instance id.
  final id = DateTime.now().microsecondsSinceEpoch.toString();

  /// Constructor to create an instance of [TextRecognizer].
  TextRecognizer({this.script = TextRecognitionScript.latin});

  /// Processes the given [InputImage]  for text recognition and returns a [RecognizedText] object.
  Future<RecognizedText> processImage(InputImage inputImage) async {
    final result = await _channel.invokeMethod(
        'vision#startTextRecognizer', <String, dynamic>{
      'id': id,
      'imageData': inputImage.toJson(),
      'script': script.index
    });
    return RecognizedText.fromJson(result);
  }

  /// Closes the recognizer and releases its resources.
  Future<void> close() =>
      _channel.invokeMethod('vision#closeTextRecognizer', {'id': id});
}

/// Configurations for [TextRecognizer] for different languages.
enum TextRecognitionScript {
  latin,
  chinese,
  devanagiri,
  japanese,
  korean,
}

/// Recognized text in an image.
class RecognizedText {
  /// String containing all the text identified in an image. The string is empty if no text was recognized.
  final String text;

  /// All the blocks of text present in image.
  final List<TextBlock> blocks;

  /// Constructor to create an instance of [RecognizedText].
  RecognizedText({required this.text, required this.blocks});

  /// Returns an instance of [RecognizedText] from a given [json].
  factory RecognizedText.fromJson(Map<dynamic, dynamic> json) {
    final resText = json['text'];
    final textBlocks = <TextBlock>[];
    for (final block in json['blocks']) {
      final textBlock = TextBlock.fromJson(block);
      textBlocks.add(textBlock);
    }
    return RecognizedText(text: resText, blocks: textBlocks);
  }
}

/// A text block recognized in an image that consists of a list of text lines.
class TextBlock {
  /// String representation of the text block that was recognized.
  final String text;

  /// List of text lines that make up the block.
  final List<TextLine> lines;

  /// Rect that contains the text block.
  final Rect boundingBox;

  /// List of recognized languages in the text block. If no languages were recognized, the list is empty.
  final List<String> recognizedLanguages;

  /// List of corner points of the text block in clockwise order starting with the top left point relative to the image in the default coordinate space.
  final List<Point<int>> cornerPoints;

  /// Constructor to create an instance of [TextBlock].
  TextBlock(
      {required this.text,
        required this.lines,
        required this.boundingBox,
        required this.recognizedLanguages,
        required this.cornerPoints});

  /// Returns an instance of [TextBlock] from a given [json].
  factory TextBlock.fromJson(Map<dynamic, dynamic> json) {
    final text = json['text'];
    final rect = RectJson.fromJson(json['rect']);
    final recognizedLanguages =
    _listToRecognizedLanguages(json['recognizedLanguages']);
    final points = _listToCornerPoints(json['points']);
    final lines = <TextLine>[];
    for (final line in json['lines']) {
      final textLine = TextLine.fromJson(line);
      lines.add(textLine);
    }
    return TextBlock(
        text: text,
        lines: lines,
        boundingBox: rect,
        recognizedLanguages: recognizedLanguages,
        cornerPoints: points);
  }
}

/// A text line recognized in an image that consists of a list of elements.
class TextLine {
  /// String representation of the text line that was recognized.
  final String text;

  /// List of text elements that make up the line.
  final List<TextElement> elements;

  /// Rect that contains the text line.
  final Rect boundingBox;

  /// List of recognized languages in the text line. If no languages were recognized, the list is empty.
  final List<String> recognizedLanguages;

  /// The corner points of the text line in clockwise order starting with the top left point relative to the image in the default coordinate space.
  final List<Point<int>> cornerPoints;

  /// Constructor to create an instance of [TextLine].
  TextLine(
      {required this.text,
        required this.elements,
        required this.boundingBox,
        required this.recognizedLanguages,
        required this.cornerPoints});

  /// Returns an instance of [TextLine] from a given [json].
  factory TextLine.fromJson(Map<dynamic, dynamic> json) {
    final text = json['text'];
    final rect = RectJson.fromJson(json['rect']);
    final recognizedLanguages =
    _listToRecognizedLanguages(json['recognizedLanguages']);
    final points = _listToCornerPoints(json['points']);
    final elements = <TextElement>[];
    for (final element in json['elements']) {
      final textElement = TextElement.fromJson(element);
      elements.add(textElement);
    }
    return TextLine(
        text: text,
        elements: elements,
        boundingBox: rect,
        recognizedLanguages: recognizedLanguages,
        cornerPoints: points);
  }
}

/// A text element recognized in an image. A text element is roughly equivalent to a space-separated word in most languages.
class TextElement {
  /// String representation of the text element that was recognized.
  final String text;

  /// Rect that contains the text element.
  final Rect boundingBox;

  /// List of corner points of the text element in clockwise order starting with the top left point relative to the image in the default coordinate space.
  final List<Point<int>> cornerPoints;

  /// Constructor to create an instance of [TextElement].
  TextElement(
      {required this.text,
        required this.boundingBox,
        required this.cornerPoints});

  /// Returns an instance of [TextElement] from a given [json].
  factory TextElement.fromJson(Map<dynamic, dynamic> json) {
    final text = json['text'];
    final rect = RectJson.fromJson(json['rect']);
    final points = _listToCornerPoints(json['points']);
    return TextElement(text: text, boundingBox: rect, cornerPoints: points);
  }
}

/// Convert list of Object? to list of Strings.
List<String> _listToRecognizedLanguages(List<dynamic> languages) {
  final recognizedLanguages = <String>[];
  for (final obj in languages) {
    if (obj != null) {
      recognizedLanguages.add(obj);
    }
  }
  return recognizedLanguages;
}

/// Convert list of map to list of [Point].
List<Point<int>> _listToCornerPoints(List<dynamic> points) {
  final p = <Point<int>>[];
  for (final point in points) {
    p.add(Point<int>(point['x'].toInt(), point['y'].toInt()));
  }
  return p;
}
