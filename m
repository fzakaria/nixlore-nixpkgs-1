From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: rename pname to trigger rebuild
Date: Mon, 02 Jun 2025 09:54:44 +0000
Message-ID: <413040.c2929766578@nixpkgs.nixlore.dev>
In-Reply-To: <413040@nixpkgs.nixlore.dev>
References: <413040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413040#issuecomment-2929766578
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otb-x86_64-linux.log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wgcvwfypkpyiwym1yh096hn4f25giqwi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/kz57sz0qfmbsjvmzy1s6hq7panxdbpqd-diffs.patch
patching file Modules/Core/Conversion/include/otbLabelImageToOGRDataSourceFilter.hxx
patching file Modules/Core/Conversion/include/otbLabelImageToOGRDataSourceFilter.hxx
patching file Modules/Core/Conversion/include/otbLabelImageToOGRDataSourceFilter.hxx
patching file Modules/Core/Conversion/include/otbLabelImageToOGRDataSourceFilter.hxx
patching file Modules/Core/Conversion/include/otbLabelImageToVectorDataFilter.hxx
patching file Modules/Core/Conversion/include/otbLabelImageToVectorDataFilter.hxx
patching file Modules/Core/Conversion/include/otbLabelImageToVectorDataFilter.hxx
patching file Modules/Core/Conversion/include/otbOGRDataSourceToLabelImageFilter.hxx
patching file Modules/Core/Conversion/include/otbOGRDataSourceToLabelImageFilter.hxx
patching file Modules/Core/Conversion/include/otbOGRDataSourceToLabelImageFilter.hxx
patching file Modules/Core/Conversion/include/otbRasterizeVectorDataFilter.hxx
patching file Modules/Core/Conversion/include/otbRasterizeVectorDataFilter.hxx
patching file Modules/Core/Conversion/include/otbVectorDataToLabelImageFilter.hxx
patching file Modules/Core/Conversion/include/otbVectorDataToLabelImageFilter.hxx
patching file Modules/Core/IO/IOGDAL/include/otbGDALDatasetWrapper.h
patching file Modules/Core/IO/IOGDAL/include/otbGDALDatasetWrapper.h
patching file Modules/Core/IO/IOGDAL/include/otbGDALDriverManagerWrapper.h
patching file Modules/Core/IO/IOGDAL/include/otbGDALDriverManagerWrapper.h
patching file Modules/Core/IO/IOGDAL/include/otbGDALDriverManagerWrapper.h
patching file Modules/Core/IO/IOGDAL/src/otbGDALDriverManagerWrapper.cxx
patching file Modules/Core/IO/IOGDAL/src/otbGDALDriverManagerWrapper.cxx
patching file Modules/Core/IO/IOGDAL/src/otbGDALDriverManagerWrapper.cxx
patching file Modules/Core/IO/IOGDAL/src/otbGDALDriverManagerWrapper.cxx
patching file Modules/Core/IO/IOGDAL/src/otbGDALImageIO.cxx
patching file Modules/Core/IO/IOGDAL/src/otbGDALImageIO.cxx
patching file Modules/Core/IO/IOGDAL/src/otbGDALImageIO.cxx
patching file Modules/Core/IO/IOGDAL/src/otbGDALImageIO.cxx
patching file SuperBuild/CMake/External_boost.cmake
patching file SuperBuild/CMake/External_boost.cmake
patching file SuperBuild/CMake/External_gdal.cmake
patching file SuperBuild/CMake/External_gdal.cmake
patching file SuperBuild/CMake/External_hdf4.cmake
patching file SuperBuild/CMake/External_hdf5.cmake
patching file SuperBuild/CMakeLists.txt
Hunk #1 succeeded at 31 with fuzz 2 (offset 9 lines).
applying patch /nix/store/h1b9cas9a49bsfcv4jjlfy95illy73q7-1-otb-swig-include-itk.diff
patching file Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/share/doc/OTB -DCMAKE_INSTALL_INFODIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/include -DCMAKE_INSTALL_SBINDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/strip -DCMAKE_RANLIB=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/ranlib -DCMAKE_AR=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03 -DOTBGroup_Core:BOOL=TRUE -DOTB_BUILD_FeaturesExtraction:BOOL=TRUE -DOTB_BUILD_Hyperspectral:BOOL=TRUE -DOTB_BUILD_Learning:BOOL=TRUE -DOTB_BUILD_Miscellaneous:BOOL=TRUE -DOTB_USE_OPENMP:BOOL=FALSE -DOTB_BUILD_RemoteModules:BOOL=TRUE -DOTB_BUILD_SAR:BOOL=TRUE -DOTB_USE_SHARK:BOOL=TRUE -DOTB_BUILD_Segmentation:BOOL=TRUE -DOTB_BUILD_StereoProcessing:BOOL=TRUE -DOTBGroup_ThirdParty:BOOL=TRUE -DOTB_WRAP_PYTHON:BOOL=TRUE -DBUILD_TESTING:BOOL=TRUE -DOTB_USE_FFTW:BOOL=FALSE
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Python: /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12 (found version "3.12.10") found components: Interpreter Development Development.Module Development.Embed
-- Python Library directory : /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib
-- Python Headers directory : /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/include/python3.12
-- OTB-v 9.1.1 - Changes since version 9.1.0 (March 19th, 2024)
-- 9.1.1
-- M: 9, m: 1, p: 1
-- Performing Test C_HAS_WARNING-Wno-uninitialized
-- Performing Test C_HAS_WARNING-Wno-uninitialized - Success
-- Performing Test C_HAS_WARNING-Wno-unused-parameter
-- Performing Test C_HAS_WARNING-Wno-unused-parameter - Success
-- Performing Test C_HAS_WARNING-Wall
-- Performing Test C_HAS_WARNING-Wall - Success
-- Performing Test C_HAS_WARNING-Wno-long-double
-- Performing Test C_HAS_WARNING-Wno-long-double - Failed
-- Performing Test C_HAS_WARNING-Wcast-align
-- Performing Test C_HAS_WARNING-Wcast-align - Success
-- Performing Test C_HAS_WARNING-Wdisabled-optimization
-- Performing Test C_HAS_WARNING-Wdisabled-optimization - Success
-- Performing Test C_HAS_WARNING-Wextra
-- Performing Test C_HAS_WARNING-Wextra - Success
-- Performing Test C_HAS_WARNING-Wformat=2
-- Performing Test C_HAS_WARNING-Wformat=2 - Success
-- Performing Test C_HAS_WARNING-Winvalid-pch
-- Performing Test C_HAS_WARNING-Winvalid-pch - Success
-- Performing Test C_HAS_WARNING-Wno-format-nonliteral
-- Performing Test C_HAS_WARNING-Wno-format-nonliteral - Success
-- Performing Test C_HAS_WARNING-Wpointer-arith
-- Performing Test C_HAS_WARNING-Wpointer-arith - Success
-- Performing Test C_HAS_WARNING-Wunused
-- Performing Test C_HAS_WARNING-Wunused - Success
-- Performing Test C_HAS_WARNING-Wwrite-strings
-- Performing Test C_HAS_WARNING-Wwrite-strings - Success
-- Performing Test C_HAS_WARNING-funit-at-a-time
-- Performing Test C_HAS_WARNING-funit-at-a-time - Success
-- Performing Test C_HAS_WARNING-Wno-strict-overflow
-- Performing Test C_HAS_WARNING-Wno-strict-overflow - Success
-- Performing Test CXX_HAS_WARNING-Wall
-- Performing Test CXX_HAS_WARNING-Wall - Success
-- Performing Test CXX_HAS_WARNING-Wno-long-double
-- Performing Test CXX_HAS_WARNING-Wno-long-double - Failed
-- Performing Test CXX_HAS_WARNING-Wcast-align
-- Performing Test CXX_HAS_WARNING-Wcast-align - Success
-- Performing Test CXX_HAS_WARNING-Wdisabled-optimization
-- Performing Test CXX_HAS_WARNING-Wdisabled-optimization - Success
-- Performing Test CXX_HAS_WARNING-Wextra
-- Performing Test CXX_HAS_WARNING-Wextra - Success
-- Performing Test CXX_HAS_WARNING-Wformat=2
-- Performing Test CXX_HAS_WARNING-Wformat=2 - Success
-- Performing Test CXX_HAS_WARNING-Winvalid-pch
-- Performing Test CXX_HAS_WARNING-Winvalid-pch - Success
-- Performing Test CXX_HAS_WARNING-Wno-format-nonliteral
-- Performing Test CXX_HAS_WARNING-Wno-format-nonliteral - Success
-- Performing Test CXX_HAS_WARNING-Wpointer-arith
-- Performing Test CXX_HAS_WARNING-Wpointer-arith - Success
-- Performing Test CXX_HAS_WARNING-Wunused
-- Performing Test CXX_HAS_WARNING-Wunused - Success
-- Performing Test CXX_HAS_WARNING-Wwrite-strings
-- Performing Test CXX_HAS_WARNING-Wwrite-strings - Success
-- Performing Test CXX_HAS_WARNING-funit-at-a-time
-- Performing Test CXX_HAS_WARNING-funit-at-a-time - Success
-- Performing Test CXX_HAS_WARNING-Wno-strict-overflow
-- Performing Test CXX_HAS_WARNING-Wno-strict-overflow - Success
-- Performing Test CXX_HAS_WARNING-Wno-deprecated
-- Performing Test CXX_HAS_WARNING-Wno-deprecated - Success
-- Performing Test CXX_HAS_WARNING-Wno-invalid-offsetof
-- Performing Test CXX_HAS_WARNING-Wno-invalid-offsetof - Success
-- Performing Test CXX_HAS_WARNING-Woverloaded-virtual
-- Performing Test CXX_HAS_WARNING-Woverloaded-virtual - Success
-- Performing Test CXX_HAS_WARNING-Wstrict-null-sentinel
-- Performing Test CXX_HAS_WARNING-Wstrict-null-sentinel - Success
-- SIMD extensions requested with OTB_USE_SSE_FLAGS=ON
-- Performing Test HAVE_SSE2_EXTENSIONS
-- Performing Test HAVE_SSE2_EXTENSIONS - Success
-- Adding '-msse2 -mfpmath=sse' to OTB_REQUIRED_CXX_FLAGS
-- Performing Test CXX_HAS_DISABLE_OPTIMIZATION_FLAG
-- Performing Test CXX_HAS_DISABLE_OPTIMIZATION_FLAG - Success
-- Disabled OTBGSL because OTB_USE_GSL is OFF
-- Disabled OTBlibkml because OTB_USE_LIBKML is OFF
-- Disabled OTBIOKML because OTB_USE_LIBKML is OFF
-- Disabled OTBKMZWriter because OTB_USE_LIBKML is OFF
-- Enabled OTB6S, needed by [OTBOpticalCalibration;OTBGroup_ThirdParty].
-- Enabled OTBAnomalyDetection, needed by [OTBGroup_Hyperspectral;OTBAppHyperspectral].
-- Enabled OTBAppCore, needed by [OTBGroup_Core;OTBApplicationEngine-Test;OTBCommandLine-Test].
-- Enabled OTBAppFeaturesExtraction, needed by [OTBGroup_FeaturesExtraction;OTBAppLearning-Test].
-- Enabled OTBAppHyperspectral, needed by [OTBGroup_Hyperspectral].
-- Enabled OTBAppLearning, needed by [OTBGroup_Learning].
-- Enabled OTBAppMiscellaneous, needed by [OTBGroup_Miscellaneous].
-- Enabled OTBAppSAR, needed by [OTBGroup_SAR].
-- Enabled OTBAppSegmentation, needed by [OTBGroup_Segmentation].
-- Enabled OTBAppStereo, needed by [OTBGroup_StereoProcessing].
-- Enabled OTBApplicationEngine, needed by [OTBAppCore;OTBCommandLine;OTBAppFeaturesExtraction;OTBAppHyperspectral;OTBAppLearning;OTBAppMiscellaneous;OTBAppSAR;OTBAppSegmentation;OTBAppStereo;OTBGroup_Core;OTBQGIS;OTBSWIGWrapper].
-- Enabled OTBBoost, needed by [OTBBoostAdapters;OTBCommon;OTBGdalAdapters;OTBConversion;OTBTransform;OTBImageBase-Test;OTBUnmixing;OTBAppLearning;OTBLearningBase-Test;OTBSupervised-Test;OTBDimensionalityReductionLearning;OTBGroup_ThirdParty].
-- Enabled OTBBoostAdapters, needed by [OTBApplicationEngine;OTBCommon;OTBMetadata;OTBGdalAdapters;OTBImageIO;OTBIOGDAL;OTBImageManipulation;OTBProjection;OTBTransform;OTBAppCore;OTBIOXML;OTBOpticalCalibration;OTBAppFeaturesExtraction;OTBEndmembersExtraction;OTBSupervised;OTBMarkov;OTBSimulation;OTBGroup_Core].
-- Enabled OTBCCOBIA, needed by [OTBAppSegmentation;OTBMeanShift;OTBGroup_Segmentation].
-- Enabled OTBCarto, needed by [OTBAppCore;OTBAppFeaturesExtraction;OTBGroup_Core].
-- Enabled OTBChangeDetection, needed by [OTBAppFeaturesExtraction;OTBGroup_FeaturesExtraction].
-- Enabled OTBCloudDetection, needed by [OTBGroup_FeaturesExtraction].
-- Enabled OTBColorMap, needed by [OTBGroup_Core;OTBComplexImage;OTBAppFeaturesExtraction;OTBAppLearning].
-- Enabled OTBCommandLine, needed by [OTBApplicationEngine-Test;OTBAppCore-Test;OTBAppFeaturesExtraction-Test;OTBAppHyperspectral-Test;OTBAppLearning-Test;OTBAppMiscellaneous-Test;OTBAppSAR-Test;OTBAppSegmentation-Test;OTBAppStereo-Test;OTBGroup_Core].
-- Enabled OTBCommon, needed by [OTBApplicationEngine;OTBImageBase;OTBMetadata;OTBGdalAdapters;OTBTestKernel;OTBImageIO;OTBExtendedFilename;OTBIOGDAL;OTBVectorDataBase;OTBObjectList;OTBVectorDataIO;OTBVectorDataManipulation;OTBImageManipulation;OTBInterpolation;OTBStreaming;OTBImageList;OTBStatistics;OTBMosaic;OTBConversion;OTBLabelMap;OTBMoments;OTBPath;OTBProjection;OTBFunctor;OTBTransform;OTBSmoothing;OTBDensity;OTBPointSet;OTBDescriptors;OTBIOKML;OTBCommandLine;OTBEdge;OTBCarto;OTBCurlAdapters;OTBAppCore;OTBOpticalCalibration;OTBConvolution;OTBColorMap;OTBGroup_Core;OTBComplexImage;OTBDEM;OTBIndices;OTBFuzzy;OTBChangeDetection;OTBAppFeaturesExtraction;OTBContrast;OTBDimensionalityReduction;OTBWavelet;OTBMathParser;OTBMathParserX;OTBTextures;OTBEndmembersExtraction;OTBUnmixing;OTBAppLearning;OTBDempsterShafer;OTBSupervised;OTBLearningBase;OTBUnsupervised;OTBSOM;OTBSampling;OTBDimensionalityReductionLearning;OTBMarkov;OTBMorphologicalProfiles;OTBSimulation;OTBPolarimetry;OTBSARCalibration;OTBCCOBIA;OTBAppSegmentation;OTBMetrics;OTBOGRProcessing;OTBWatersheds;OTBDisparityMap;OTBStereo;OTBCorner].
-- Enabled OTBComplexImage, needed by [OTBGroup_Core].
-- Enabled OTBContrast, needed by [OTBAppFeaturesExtraction;OTBGroup_FeaturesExtraction].
-- Enabled OTBConversion, needed by [OTBMosaic;OTBEdge;OTBAppCore;OTBGroup_Core;OTBAppFeaturesExtraction;OTBAppLearning;OTBSampling;OTBSimulation-Test;OTBCCOBIA;OTBAppSegmentation;OTBMeanShift;OTBOGRProcessing].
-- Enabled OTBConvolution, needed by [OTBPanSharpening;OTBGroup_Core;OTBAppFeaturesExtraction].
-- Enabled OTBCorner, needed by [OTBGroup_FeaturesExtraction].
-- Enabled OTBCurl, needed by [OTBCurlAdapters;OTBGroup_ThirdParty].
-- Enabled OTBCurlAdapters, needed by [OTBCarto;OTBAppCore;OTBAppFeaturesExtraction;OTBGroup_Core].
-- Enabled OTBDEM, needed by [OTBGroup_Core;OTBAppStereo].
-- Enabled OTBDate, needed by [OTBMetadata;OTBGroup_ThirdParty].
-- Enabled OTBDempsterShafer, needed by [OTBAppLearning;OTBGroup_Learning].
-- Enabled OTBDensity, needed by [OTBImageManipulation-Test;OTBGroup_Core].
-- Enabled OTBDescriptors, needed by [OTBDensity-Test;OTBImageBase-Test;OTBGroup_Core;OTBAppFeaturesExtraction;OTBCorner].
-- Enabled OTBDimensionalityReduction, needed by [OTBAppFeaturesExtraction;OTBEndmembersExtraction;OTBUnmixing;OTBAppMiscellaneous;OTBGroup_FeaturesExtraction].
-- Enabled OTBDimensionalityReductionLearning, needed by [OTBGroup_Learning;OTBAppMiscellaneous].
-- Enabled OTBDisparityMap, needed by [OTBAppStereo;OTBGroup_StereoProcessing].
-- Enabled OTBEdge, needed by [OTBApplicationEngine-Test;OTBGroup_Core;OTBAppFeaturesExtraction].
-- Enabled OTBEndmembersExtraction, needed by [OTBAppHyperspectral;OTBGroup_Hyperspectral].
-- Enabled OTBExtendedFilename, needed by [OTBImageIO;OTBGroup_Core].
-- Enabled OTBFunctor, needed by [OTBProjection;OTBMosaic;OTBAppCore;OTBPanSharpening;OTBComplexImage-Test;OTBGroup_Core;OTBAppFeaturesExtraction;OTBAnomalyDetection;OTBEndmembersExtraction;OTBUnmixing;OTBAppLearning;OTBAppMiscellaneous;OTBMorphologicalProfiles;OTBPolarimetry].
-- Enabled OTBFuzzy, needed by [OTBIndices;OTBDempsterShafer;OTBGroup_Core].
-- Enabled OTBGDAL, needed by [OTBCommon;OTBGdalAdapters;OTBTestKernel;OTBIOGDAL;OTBVectorDataBase;OTBConversion;OTBProjection;OTBTransform;OTBIOKML;OTBAppFeaturesExtraction;OTBOGRProcessing;OTBGroup_ThirdParty].
-- Enabled OTBGdalAdapters, needed by [OTBMetadata;OTBTestKernel;OTBIOGDAL;OTBConversion;OTBProjection;OTBTransform;OTBAppFeaturesExtraction;OTBAppLearning;OTBAppSegmentation;OTBOGRProcessing;OTBGroup_Core].
-- Enabled OTBIOGDAL, needed by [OTBExtendedFilename;OTBVectorDataIO;OTBImageManipulation;OTBConversion;OTBTransform;OTBImageIO;OTBGroup_Core].
-- Enabled OTBIOXML, needed by [OTBAppCore;OTBAppFeaturesExtraction;OTBAppLearning;OTBSampling-Test;OTBAppMiscellaneous;OTBGroup_Core].
-- Enabled OTBITK, needed by [OTBCommon;OTBImageBase;OTBGdalAdapters;OTBTestKernel;OTBIOGDAL;OTBVectorDataBase;OTBObjectList;OTBVectorDataIO;OTBVectorDataManipulation;OTBImageManipulation;OTBInterpolation;OTBStreaming;OTBImageList;OTBStatistics;OTBConversion;OTBLabelMap;OTBMoments;OTBPath;OTBFunctor;OTBProjection;OTBTransform;OTBSmoothing;OTBDensity;OTBPointSet;OTBDescriptors;OTBIOKML;OTBExtendedFilename;OTBImageIO;OTBMetadata;OTBApplicationEngine;OTBCommandLine;OTBEdge;OTBCurlAdapters;OTBCarto;OTBIOXML;OTBAppCore;OTBOpticalCalibration;OTBConvolution;OTBPanSharpening;OTBColorMap;OTBComplexImage-Test;OTBDEM;OTBFuzzy;OTBIndices;OTBChangeDetection;OTBContrast;OTBDimensionalityReduction;OTBWavelet;OTBAppFeaturesExtraction;OTBMathParser;OTBMathParserX;OTBTextures;OTBCloudDetection;OTBAnomalyDetection;OTBEndmembersExtraction;OTBUnmixing;OTBDempsterShafer;OTBSupervised;OTBLearningBase;OTBUnsupervised;OTBAppLearning;OTBMajorityVoting;OTBSOM;OTBSampling;OTBDimensionalityReductionLearning;OTBLandSatClassifier-Test;OTBMarkov;OTBAppMiscellaneous;OTBMorphologicalProfiles;OTBSimulation;OTBImageNoise;OTBPolarimetry;OTBSARCalibration;OTBCCOBIA;OTBAppSegmentation;OTBMeanShift;OTBMetrics;OTBOGRProcessing;OTBLabelling;OTBWatersheds;OTBDisparityMap;OTBStereo;OTBAppStereo;OTBGroup_ThirdParty;OTBKMZWriter;OTBQGIS;OTBSWIGWrapper;OTBCorner;OTBTimeSeries].
-- Enabled OTBImageBase, needed by [OTBCommon-Test;OTBTestKernel;OTBIOGDAL;OTBVectorDataBase;OTBObjectList-Test;OTBVectorDataManipulation;OTBImageManipulation;OTBInterpolation;OTBStreaming;OTBImageList-Test;OTBStatistics;OTBConversion;OTBLabelMap;OTBPath;OTBMoments-Test;OTBFunctor;OTBProjection;OTBTransform-Test;OTBSmoothing;OTBPointSet-Test;OTBDescriptors;OTBDensity-Test;OTBExtendedFilename-Test;OTBImageIO;OTBMetadata-Test;OTBApplicationEngine;OTBEdge;OTBCarto;OTBAppCore;OTBOpticalCalibration;OTBConvolution-Test;OTBPanSharpening;OTBColorMap-Test;OTBComplexImage-Test;OTBDEM;OTBGroup_Core;OTBIndices-Test;OTBChangeDetection-Test;OTBContrast;OTBContrast-Test;OTBDimensionalityReduction;OTBWavelet-Test;OTBAppFeaturesExtraction;OTBMathParser-Test;OTBMathParserX-Test;OTBTextures-Test;OTBCloudDetection-Test;OTBAnomalyDetection-Test;OTBEndmembersExtraction;OTBUnmixing;OTBDempsterShafer;OTBSupervised;OTBLearningBase;OTBUnsupervised;OTBUnsupervised-Test;OTBSupervised-Test;OTBAppLearning;OTBMajorityVoting-Test;OTBSOM;OTBSampling-Test;OTBLandSatClassifier-Test;OTBMarkov-Test;OTBAppMiscellaneous;OTBMorphologicalProfiles;OTBSimulation;OTBImageNoise-Test;OTBPolarimetry-Test;OTBSARCalibration-Test;OTBCCOBIA-Test;OTBAppSegmentation;OTBMeanShift-Test;OTBMetrics-Test;OTBLabelling-Test;OTBOGRProcessing-Test;OTBWatersheds-Test;OTBDisparityMap;OTBStereo;OTBAppStereo;OTBKMZWriter;OTBCorner-Test].
-- Enabled OTBImageIO, needed by [OTBTestKernel;OTBObjectList-Test;OTBInterpolation-Test;OTBImageList-Test;OTBStreaming-Test;OTBPath-Test;OTBMoments-Test;OTBLabelMap-Test;OTBTransform-Test;OTBProjection-Test;OTBConversion-Test;OTBSmoothing-Test;OTBStatistics-Test;OTBPointSet-Test;OTBDescriptors-Test;OTBDensity-Test;OTBImageManipulation-Test;OTBVectorDataManipulation-Test;OTBIOGDAL-Test;OTBExtendedFilename-Test;OTBMetadata-Test;OTBImageBase-Test;OTBCommon-Test;OTBApplicationEngine;OTBEdge-Test;OTBCarto;OTBOpticalCalibration-Test;OTBConvolution-Test;OTBPanSharpening-Test;OTBColorMap-Test;OTBComplexImage-Test;OTBDEM-Test;OTBIndices-Test;OTBChangeDetection-Test;OTBContrast-Test;OTBDimensionalityReduction-Test;OTBWavelet-Test;OTBMathParser-Test;OTBMathParserX-Test;OTBTextures-Test;OTBCloudDetection-Test;OTBAnomalyDetection-Test;OTBEndmembersExtraction-Test;OTBUnmixing-Test;OTBLearningBase-Test;OTBUnsupervised-Test;OTBSupervised-Test;OTBDempsterShafer-Test;OTBMajorityVoting-Test;OTBSOM-Test;OTBSampling-Test;OTBLandSatClassifier-Test;OTBMarkov-Test;OTBMorphologicalProfiles-Test;OTBSimulation-Test;OTBImageNoise-Test;OTBPolarimetry-Test;OTBSARCalibration-Test;OTBCCOBIA-Test;OTBAppSegmentation;OTBMeanShift-Test;OTBMetrics-Test;OTBLabelling-Test;OTBOGRProcessing-Test;OTBWatersheds-Test;OTBStereo-Test;OTBDisparityMap-Test;OTBAppStereo;OTBGroup_Core;OTBKMZWriter;OTBCorner-Test].
-- Enabled OTBImageList, needed by [OTBStreaming;OTBGroup_Core;OTBWavelet;OTBMorphologicalProfiles].
-- Enabled OTBImageManipulation, needed by [OTBVectorDataManipulation;OTBInterpolation-Test;OTBMoments-Test;OTBProjection;OTBTransform-Test;OTBStatistics-Test;OTBDescriptors-Test;OTBTestKernel;OTBImageBase-Test;OTBApplicationEngine;OTBEdge;OTBCarto;OTBAppCore;OTBOpticalCalibration;OTBPanSharpening;OTBDEM;OTBGroup_Core;OTBIndices;OTBChangeDetection;OTBContrast;OTBDimensionalityReduction;OTBAppFeaturesExtraction;OTBMathParser;OTBCloudDetection;OTBEndmembersExtraction;OTBAppLearning;OTBSOM-Test;OTBSampling;OTBAppMiscellaneous;OTBSimulation;OTBImageNoise;OTBSARCalibration;OTBAppSegmentation;OTBLabelling;OTBAppStereo;OTBKMZWriter;OTBCorner].
-- Enabled OTBImageNoise, needed by [OTBAppSAR;OTBGroup_FeaturesExtraction].
-- Enabled OTBIndices, needed by [OTBGroup_Core;OTBAppFeaturesExtraction;OTBAppLearning;OTBLandSatClassifier;OTBSimulation].
-- Enabled OTBInterpolation, needed by [OTBImageManipulation;OTBMoments-Test;OTBTransform;OTBStatistics-Test;OTBPointSet;OTBDescriptors-Test;OTBGroup_Core;OTBAppLearning;OTBSimulation;OTBStereo;OTBAppStereo].
-- Enabled OTBLabelMap, needed by [OTBConversion;OTBGroup_Core;OTBSupervised;OTBSimulation;OTBCCOBIA;OTBAppSegmentation;OTBMetrics-Test].
-- Enabled OTBLabelling, needed by [OTBOGRProcessing;OTBGroup_Segmentation].
-- Enabled OTBLandSatClassifier, needed by [OTBGroup_Learning].
-- Enabled OTBLearningBase, needed by [OTBSupervised;OTBUnsupervised;OTBAppLearning;OTBDimensionalityReductionLearning;OTBGroup_Learning;OTBSimulation-Test].
-- Enabled OTBLibSVM, needed by [OTBSupervised;OTBSimulation-Test;OTBGroup_ThirdParty].
-- Enabled OTBMajorityVoting, needed by [OTBAppLearning;OTBGroup_Core].
-- Enabled OTBMarkov, needed by [OTBGroup_Learning].
-- Enabled OTBMathParser, needed by [OTBAppFeaturesExtraction;OTBDempsterShafer;OTBAppLearning;OTBCCOBIA;OTBMeanShift;OTBAppStereo;OTBGroup_FeaturesExtraction].
-- Enabled OTBMathParserX, needed by [OTBAppFeaturesExtraction;OTBGroup_FeaturesExtraction].
-- Enabled OTBMeanShift, needed by [OTBAppSegmentation;OTBGroup_Segmentation].
-- Enabled OTBMetadata, needed by [OTBImageBase;OTBIOGDAL;OTBVectorDataBase;OTBVectorDataIO;OTBImageManipulation;OTBImageList;OTBStreaming;OTBProjection;OTBTransform;OTBConversion;OTBIOKML;OTBImageIO;OTBTestKernel;OTBApplicationEngine;OTBOpticalCalibration;OTBIndices;OTBGroup_Core;OTBDempsterShafer;OTBMajorityVoting;OTBSimulation;OTBSARCalibration;OTBKMZWriter].
-- Enabled OTBMetrics, needed by [OTBAppSegmentation;OTBGroup_Segmentation].
-- Enabled OTBMoments, needed by [OTBLabelMap;OTBImageBase-Test;OTBGroup_Core;OTBAppMiscellaneous].
-- Enabled OTBMorphologicalProfiles, needed by [OTBAppMiscellaneous;OTBAppSegmentation;OTBGroup_Segmentation].
-- Enabled OTBMosaic, needed by [OTBStatistics;OTBGroup_Core].
-- Enabled OTBMuParser, needed by [OTBMathParser;OTBGroup_ThirdParty].
-- Enabled OTBMuParserX, needed by [OTBMathParserX;OTBGroup_ThirdParty].
-- Enabled OTBOGRProcessing, needed by [OTBAppSegmentation;OTBGroup_Segmentation].
-- Enabled OTBObjectList, needed by [OTBVectorDataBase;OTBImageManipulation;OTBImageList;OTBPath;OTBStatistics;OTBDescriptors;OTBVectorDataManipulation;OTBImageIO;OTBMetadata;OTBApplicationEngine;OTBEdge;OTBAppCore;OTBOpticalCalibration;OTBIndices-Test;OTBGroup_Core;OTBDimensionalityReduction;OTBMathParser-Test;OTBAppFeaturesExtraction;OTBDempsterShafer-Test;OTBAppLearning;OTBAppMiscellaneous;OTBSimulation;OTBStereo;OTBDisparityMap-Test;OTBAppStereo].
-- Enabled OTBOpenCV, needed by [OTBSupervised;OTBGroup_ThirdParty].
-- Enabled OTBOpticalCalibration, needed by [OTBAppCore;OTBGroup_Core;OTBSimulation].
-- Enabled OTBPanSharpening, needed by [OTBAppCore;OTBGroup_Core].
-- Enabled OTBPath, needed by [OTBMoments;OTBVectorDataManipulation;OTBEdge;OTBIndices;OTBGroup_Core;OTBMathParser].
-- Enabled OTBPointSet, needed by [OTBDensity;OTBDescriptors;OTBGroup_Core;OTBLabelling;OTBDisparityMap;OTBCorner].
-- Enabled OTBPolarimetry, needed by [OTBAppSAR;OTBGroup_FeaturesExtraction].
-- Enabled OTBProjection, needed by [OTBLabelMap-Test;OTBTransform-Test;OTBConversion-Test;OTBStatistics;OTBVectorDataManipulation-Test;OTBIOKML;OTBIOGDAL-Test;OTBApplicationEngine;OTBEdge;OTBCarto;OTBAppCore;OTBIndices-Test;OTBGroup_Core;OTBChangeDetection;OTBMathParser-Test;OTBAppFeaturesExtraction;OTBEndmembersExtraction;OTBAppLearning;OTBCCOBIA;OTBOGRProcessing;OTBAppSegmentation;OTBKMZWriter-Test].
-- Enabled OTBQGIS, needed by [OTBGroup_Core].
-- Enabled OTBSARCalibration, needed by [OTBAppSAR;OTBGroup_SAR].
-- Enabled OTBSOM, needed by [OTBAppLearning;OTBDimensionalityReductionLearning;OTBGroup_Learning].
-- Enabled OTBSWIGWrapper, needed by [OTBGroup_Core].
-- Enabled OTBSampling, needed by [OTBAppLearning;OTBGroup_Learning].
-- Enabled OTBShark, needed by [OTBLearningBase;OTBUnsupervised;OTBSupervised;OTBDimensionalityReductionLearning;OTBGroup_ThirdParty].
-- Enabled OTBSiftFast, needed by [OTBDescriptors;OTBGroup_ThirdParty].
-- Enabled OTBSimulation, needed by [OTBGroup_Miscellaneous].
-- Enabled OTBSmoothing, needed by [OTBConversion-Test;OTBGroup_Core;OTBAppFeaturesExtraction;OTBCCOBIA-Test;OTBMeanShift;OTBOGRProcessing;OTBAppSegmentation].
-- Enabled OTBStatistics, needed by [OTBStreaming-Test;OTBImageIO-Test;OTBImageBase-Test;OTBPanSharpening;OTBAppCore;OTBGroup_Core;OTBChangeDetection;OTBDimensionalityReduction;OTBMathParserX;OTBAppFeaturesExtraction;OTBEndmembersExtraction;OTBAppHyperspectral;OTBUnmixing;OTBSampling;OTBAppLearning;OTBAppMiscellaneous;OTBSimulation;OTBSARCalibration-Test;OTBAppSegmentation;OTBStereo;OTBAppStereo].
-- Enabled OTBStereo, needed by [OTBDisparityMap;OTBAppStereo;OTBGroup_StereoProcessing].
-- Enabled OTBStreaming, needed by [OTBImageManipulation;OTBConversion;OTBStatistics;OTBPointSet;OTBImageIO;OTBEdge;OTBAppCore;OTBGroup_Core;OTBAppFeaturesExtraction;OTBAppLearning;OTBCCOBIA;OTBOGRProcessing].
-- Enabled OTBSupervised, needed by [OTBDempsterShafer;OTBAppLearning;OTBGroup_Learning;OTBSimulation-Test].
-- Enabled OTBTestKernel, needed by [OTBGdalAdapters-Test;OTBObjectList-Test;OTBVectorDataBase-Test;OTBInterpolation-Test;OTBImageList-Test;OTBPath-Test;OTBMoments-Test;OTBFunctor-Test;OTBTransform-Test;OTBProjection-Test;OTBLabelMap-Test;OTBSmoothing-Test;OTBConversion-Test;OTBStatistics-Test;OTBStreaming-Test;OTBPointSet-Test;OTBDescriptors-Test;OTBDensity-Test;OTBImageManipulation-Test;OTBVectorDataManipulation-Test;OTBIOKML-Test;OTBVectorDataIO-Test;OTBIOGDAL-Test;OTBExtendedFilename-Test;OTBImageIO-Test;OTBMetadata-Test;OTBImageBase-Test;OTBCommon-Test;OTBCommandLine-Test;OTBEdge-Test;OTBApplicationEngine-Test;OTBCurlAdapters-Test;OTBCarto-Test;OTBIOXML-Test;OTBOpticalCalibration-Test;OTBConvolution-Test;OTBPanSharpening-Test;OTBAppCore-Test;OTBColorMap-Test;OTBComplexImage-Test;OTBDEM-Test;OTBFuzzy-Test;OTBIndices-Test;OTBChangeDetection-Test;OTBContrast-Test;OTBDimensionalityReduction-Test;OTBWavelet-Test;OTBMathParser-Test;OTBMathParserX-Test;OTBTextures-Test;OTBAppFeaturesExtraction-Test;OTBCloudDetection-Test;OTBAnomalyDetection-Test;OTBEndmembersExtraction-Test;OTBUnmixing-Test;OTBAppHyperspectral-Test;OTBLearningBase-Test;OTBUnsupervised-Test;OTBSupervised-Test;OTBDempsterShafer-Test;OTBMajorityVoting-Test;OTBSOM-Test;OTBSampling-Test;OTBAppLearning-Test;OTBDimensionalityReductionLearning-Test;OTBLandSatClassifier-Test;OTBMarkov-Test;OTBMorphologicalProfiles-Test;OTBAppMiscellaneous-Test;OTBSimulation-Test;OTBImageNoise-Test;OTBPolarimetry-Test;OTBSARCalibration-Test;OTBAppSAR-Test;OTBCCOBIA-Test;OTBMeanShift-Test;OTBMetrics-Test;OTBLabelling-Test;OTBOGRProcessing-Test;OTBWatersheds-Test;OTBAppSegmentation-Test;OTBStereo-Test;OTBDisparityMap-Test;OTBAppStereo-Test;OTBKMZWriter-Test;OTBGroup_Core;OTBCorner-Test;OTBTimeSeries-Test].
-- Enabled OTBTextures, needed by [OTBAppFeaturesExtraction;OTBGroup_FeaturesExtraction].
-- Enabled OTBTimeSeries, needed by [OTBGroup_FeaturesExtraction].
-- Enabled OTBTinyXML, needed by [OTBIOGDAL;OTBMetadata;OTBApplicationEngine;OTBCommandLine;OTBCurlAdapters-Test;OTBCarto;OTBIOXML;OTBFuzzy;OTBGroup_ThirdParty].
-- Enabled OTBTransform, needed by [OTBProjection;OTBImageManipulation;OTBDescriptors;OTBVectorDataManipulation;OTBApplicationEngine;OTBCarto;OTBAppCore;OTBDEM;OTBGroup_Core;OTBAppFeaturesExtraction;OTBAppSegmentation;OTBStereo;OTBDisparityMap;OTBAppStereo;OTBKMZWriter].
-- Enabled OTBUnmixing, needed by [OTBAppHyperspectral;OTBGroup_Hyperspectral].
-- Enabled OTBUnsupervised, needed by [OTBSupervised;OTBAppLearning;OTBGroup_Learning].
-- Enabled OTBVectorDataBase, needed by [OTBIOGDAL;OTBObjectList-Test;OTBVectorDataIO;OTBImageList-Test;OTBPath;OTBLabelMap;OTBProjection;OTBConversion;OTBStatistics-Test;OTBVectorDataManipulation;OTBIOKML;OTBApplicationEngine;OTBEdge;OTBCarto;OTBAppCore;OTBIndices;OTBGroup_Core;OTBMathParser;OTBAppFeaturesExtraction;OTBDempsterShafer;OTBAppLearning;OTBSimulation-Test;OTBCCOBIA-Test;OTBAppSegmentation;OTBKMZWriter;OTBCorner].
-- Enabled OTBVectorDataIO, needed by [OTBVectorDataBase-Test;OTBPath-Test;OTBProjection-Test;OTBLabelMap-Test;OTBConversion-Test;OTBStatistics-Test;OTBVectorDataManipulation-Test;OTBApplicationEngine;OTBEdge-Test;OTBCarto;OTBIndices-Test;OTBMathParser-Test;OTBDempsterShafer-Test;OTBAppLearning;OTBSimulation-Test;OTBCCOBIA-Test;OTBKMZWriter;OTBGroup_Core;OTBCorner-Test].
-- Enabled OTBVectorDataManipulation, needed by [OTBVectorDataIO;OTBLabelMap;OTBProjection;OTBConversion;OTBAppCore;OTBGroup_Core;OTBAppFeaturesExtraction;OTBDempsterShafer;OTBAppLearning;OTBCorner].
-- Enabled OTBWatersheds, needed by [OTBAppSegmentation;OTBGroup_Segmentation].
-- Enabled OTBWavelet, needed by [OTBDimensionalityReduction-Test;OTBUnmixing;OTBAppMiscellaneous;OTBGroup_FeaturesExtraction].
CMake Warning (dev) at Modules/ThirdParty/Boost/otb-module-init.cmake:39 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  CMake/OTBModuleEnablement.cmake:290 (include)
  CMakeLists.txt:288 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/ammv4hfx001g454rn0dlgibj1imn9rkw-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found suitable version "1.87.0", minimum required is "1.73.0") found components: filesystem serialization
CMake Warning (dev) at Modules/ThirdParty/Boost/otb-module-init.cmake:42 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  CMake/OTBModuleEnablement.cmake:290 (include)
  CMakeLists.txt:288 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost components: unit_test_framework
-- Found GDAL: /nix/store/wilr8yxg8z3mj1fqd0080hvapjmbh8b7-gdal-3.11.0/lib/libgdal.so (found version "3.11.0")
-- Performing Test GDAL_VERSION
-- Performing Test GDAL_VERSION - Success
-- Performing Test COMPILE_GDAL_HAS_OGR - Success
-- Performing Test GDAL_FORMATS_LIST
-- Performing Test GDAL_FORMATS_LIST - Success
-- Performing Test GDAL_HAS_JPEG
-- Performing Test GDAL_HAS_JPEG - Success
-- Performing Test GDAL_HAS_GTiff
-- Performing Test GDAL_HAS_GTiff - Success
-- Performing Test GDAL_CAN_CREATE_GTiff
-- Performing Test GDAL_CAN_CREATE_GTiff - Success
-- Performing Test GDAL_CAN_CREATE_GTiff_BIGTIFF
-- Performing Test GDAL_CAN_CREATE_GTiff_BIGTIFF - Success
-- Performing Test GDAL_CAN_CREATE_JPEG
-- Performing Test GDAL_CAN_CREATE_JPEG - Success
-- Performing Test GDAL_HAS_JP2OpenJPEG
-- Performing Test GDAL_HAS_JP2OpenJPEG - Success
-- Performing Test GDAL_CAN_CREATE_JP2OpenJPEG
-- Performing Test GDAL_CAN_CREATE_JP2OpenJPEG - Success
-- Performing Test GDAL_HAS_JP2KAK
-- Performing Test GDAL_HAS_JP2KAK - Failed
-- Performing Test GDAL_HAS_JP2ECW
-- Performing Test GDAL_HAS_JP2ECW - Failed
-- Performing Test GDAL_HAS_JPEG2000
-- Performing Test GDAL_HAS_JPEG2000 - Failed
-- Performing Test GDAL_HAS_HDF5
-- Performing Test GDAL_HAS_HDF5 - Success
-- Performing Test GDAL_HAS_HDF4
-- Performing Test GDAL_HAS_HDF4 - Success
-- Performing Test GDAL_SYMBOLS
-- Performing Test GDAL_SYMBOLS - Success
-- GDAL driver used for JPEG2000 dataset is 'OpenJPEG'
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/z88avybj8n2svi9wv1hl937k2k3mbc2d-libglvnd-1.7.0/lib/libOpenGL.so  found components: OpenGL GLX
-- Found X11: /nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12/lib/libX11.so
-- Looking for XOpenDisplay in /nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12/lib/libX11.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Found TinyXML: /nix/store/nv1i02d78rdxs6zyiqig588m4h9wm78l-tinyxml-2.6.2/lib/libtinyxml.so
-- Found CURL: /nix/store/v578vkzh0qhzczjvrzf64lqb2c74d5pk-curl-8.13.0/lib/libcurl.so (found version "8.13.0")
-- Compiling with FFTW disabled, otbOverlapSaveConvolutionImageFilter will not be available
-- Try to compile libsiftfast.cpp -- yes.
-- Performing Test IS_X86_64
-- Performing Test IS_X86_64 - Success
-- Found MuParser: /nix/store/pqnl6lynjw4zmmj5igjzanb985gb3076-muparser-2.3.5/lib/libmuparser.so
-- MuParser version is  2.3.5 >= 2.0.0 : uses '&&' and '||' logical operators, and C++ like ternary if-then-else operator
-- Found MuParserX: /nix/store/ikxli48qfg0xv1ra6avmj6v41mp3hdwr-muparserx-4.0.12/lib/libmuparserx.a
CMake Warning (dev) at CMake/FindShark.cmake:58 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  Modules/ThirdParty/Shark/otb-module-init.cmake:21 (find_package)
  CMake/OTBModuleEnablement.cmake:290 (include)
  CMakeLists.txt:288 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Shark: /nix/store/wh56cmb3dbnf4y6kbgq11av08sk3nszv-shark-4.0-unstable-2024-05-25/lib/libshark.so (found version "4.0.0")
-- Found LibSVM: /nix/store/lj2s9sbi8s3apzi0rkhg1x3ky9lsbssa-libsvm-3.33/lib/libsvm.so
-- Found OpenCV: /nix/store/9wd1ckcv6ambal1qka0jlndxg0px1660-opencv-4.11.0/lib/libopencv_core.so (found version "4.11.0")
-- Found SWIG: /nix/store/gnp12iapgvckg6v3sa0nn3v0wkhic97s-swig-4.2.1/bin/swig (found suitable version "4.2.1", minimum required is "3.0.12")
-- Found Numpy: /nix/store/gcjg4a0nlrwfd0s4gs35cndspw3l94sc-python3.12-numpy-2.2.5/lib/python3.12/site-packages/numpy/_core/include
-- ITK FOUND: /nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3
CMake Warning (dev) at Modules/Core/Wrappers/SWIG/src/python/CMakeLists.txt:62 (add_custom_command):
  The following keywords are not supported when using
  add_custom_command(TARGET): DEPENDS.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning at CMakeLists.txt:424 (message):
  XDK NOT FOUND, it will not be packaged


CMake Warning (dev) at CMakeLists.txt:445 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at CMakeLists.txt:448 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at CMakeLists.txt:465 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  "cmake --help-policy CMP0177" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/Documentation.cmake:30 (message):
  Policy CMP0106 is not set: The Documentation module is removed.  Run "cmake
  --help-policy CMP0106" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

  Documentation.cmake is VTK-specific code and should not be used in non-VTK
  projects.  This logic in this module is best shipped with the project using
  it rather than with CMake.
Call Stack (most recent call first):
  Utilities/Doxygen/CMakeLists.txt:25 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Perl: /nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0/bin/perl (found version "5.40.0")

======================= Begin of OTB cmake summary =======================

CMAKE_SOURCE_DIR          = /build/source
CMAKE_BINARY_DIR          = /build/source/build
CMAKE_INSTALL_PREFIX      = /nix/store/k79zyynpl38wn8nnmb837j2v27x0b20d-otb-test-10.0-unstable-2025-04-03
CMAKE_COMMAND             = /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/bin/cmake
CMAKE_C_COMPILER          = /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc
CMAKE_CXX_COMPILER        = /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/g++
CMAKE_MAKE_PROGRAM        = /nix/store/kv10h4pidkmx8cjs2sw2pi9rlcnighbc-gnumake-4.4.1/bin/make
CMAKE_GENERATOR           = Unix Makefiles
CMAKE_BUILD_TYPE          = Release
CMAKE_C_FLAGS             =   -Wno-uninitialized -Wno-unused-parameter -Wall -Wcast-align -Wdisabled-optimization -Wextra -Wformat=2 -Winvalid-pch -Wno-format-nonliteral -Wpointer-arith -Wunused -Wwrite-strings -funit-at-a-time -Wno-strict-overflow  
CMAKE_CXX_FLAGS           =  -msse2 -mfpmath=sse  -Wall -Wcast-align -Wdisabled-optimization -Wextra -Wformat=2 -Winvalid-pch -Wno-format-nonliteral -Wpointer-arith -Wunused -Wwrite-strings -funit-at-a-time -Wno-strict-overflow -Wno-deprecated -Wno-invalid-offsetof -Woverloaded-virtual -Wstrict-null-sentinel   -fno-sized-deallocation 
OTB_USE_6S                = ON
OTB_USE_CURL              = ON
OTB_USE_GSL               = OFF
OTB_USE_LIBKML            = OFF
OTB_USE_LIBSVM            = ON
OTB_USE_MUPARSER          = ON
OTB_USE_MUPARSERX         = ON
OTB_USE_OPENCV            = ON
OTB_USE_SHARK             = TRUE
OTB_USE_SIFTFAST          = ON
OTB_WRAP_PYTHON           = TRUE
OTB_WRAP_QGIS             = ON
OTB_DATA_ROOT             = /build/source/Data
OTB_USE_OPENMP            = FALSE
OTB_USE_SSE_FLAGS         = ON
Boost                     = 1.87.0
Boost_DIR                 = /nix/store/ammv4hfx001g454rn0dlgibj1imn9rkw-boost-1.87.0-dev/lib/cmake/Boost-1.87.0
GDAL                      = 3.11.0
GDAL_INCLUDE_DIR          = /nix/store/wilr8yxg8z3mj1fqd0080hvapjmbh8b7-gdal-3.11.0/include
GDAL_LIBRARY              = /nix/store/wilr8yxg8z3mj1fqd0080hvapjmbh8b7-gdal-3.11.0/lib/libgdal.so
GEOTIFF                   = 
ITK                       = 5.3.0
ITK_DIR                   = /nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/lib/cmake/ITK-5.3
TINYXML                   = 2.6.2
TINYXML_INCLUDE_DIR       = /nix/store/nv1i02d78rdxs6zyiqig588m4h9wm78l-tinyxml-2.6.2/include
TINYXML_LIBRARY           = /nix/store/nv1i02d78rdxs6zyiqig588m4h9wm78l-tinyxml-2.6.2/lib/libtinyxml.so

CMake 3.31.6 successfully configured OTB using Unix Makefiles generator

======================= End of OTB cmake summary =======================
-- Configuring done (61.7s)
-- Generating done (3.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025
    OTB_BUILD_RemoteModules


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 1 minutes 8 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j24 SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash
[  0%] Built target OTBBoost-all
[  0%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbStandardFilterWatcher.cxx.o
[  0%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbFilterWatcherBase.cxx.o
[  0%] Built target OTBTinyXML-all
[  0%] Built target OTBDate-all
[  0%] Built target OTBGDAL-all
[  0%] Building CXX object Modules/ThirdParty/SiftFast/src/CMakeFiles/otbsiftfast.dir/otbsiftfast/libsiftfast.cpp.o
[  0%] Built target OTBCurl-all
[  0%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbSystem.cxx.o
[  0%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbStandardWriterWatcher.cxx.o
[  0%] Built target OTBMuParserX-all
[  0%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbUtils.cxx.o
[  0%] Built target OTBLibSVM-all
[  0%] Built target OTBMuParser-all
[  1%] Built target OTBOpenCV-all
[  0%] Built target OTBShark-all
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbWriterWatcherBase.cxx.o
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbConfigurationManager.cxx.o
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbStopwatch.cxx.o
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbStringUtilities.cxx.o
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbStringToHTML.cxx.o
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbLogger.cxx.o
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbExtendedFilenameHelper.cxx.o
[  1%] Building CXX object Modules/Core/Common/src/CMakeFiles/OTBCommon.dir/otbStandardOutputPrintCallback.cxx.o
[  1%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/abort_.c.o
[  1%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/c_cos.c.o
[  1%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/backspac.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/c_abs.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/c_div.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/c_exp.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/c_log.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/c_sin.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/c_sqrt.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/cabs.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/close.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_abs.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_acos.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_asin.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_atan.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_atn2.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_cnjg.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_cosh.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_cos.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_dim.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_exp.c.o
[  2%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_imag.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_int.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_lg10.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_log.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_mod.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_nint.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_prod.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_sign.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_sin.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_sinh.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_sqrt.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_tan.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/d_tanh.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/derf_.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/derfc_.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/dolio.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/dfe.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/dtime_.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/due.c.o
[  3%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/ef1asc_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/ef1cmc_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/endfile.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/erf_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/erfc_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/err.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/etime_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/exit_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/f77_aloc.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/f77vers.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/fmt.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/fmtlib.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/ftell_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/getenv_.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_abs.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_dim.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_dnnt.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_indx.c.o
[  4%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_len.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_mod.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_nint.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/h_sign.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/hl_ge.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/hl_gt.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/hl_lt.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/hl_le.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i77vers.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_abs.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_dim.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_dnnt.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_indx.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_len.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_mod.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_nint.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/i_sign.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/iio.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/ilnw.c.o
[  5%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/inquire.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/l_ge.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/l_gt.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/l_le.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/l_lt.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/lbitbits.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/lbitshft.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/lread.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/lwrite.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/open.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_ci.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_dd.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_di.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_hh.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_ii.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_ri.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_zi.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/pow_zz.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_abs.c.o
[  6%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_acos.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_asin.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_atan.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_atn2.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_cnjg.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_cos.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_cosh.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_dim.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_exp.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_imag.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_int.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_lg10.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_log.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_mod.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_nint.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_sign.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_sin.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_sinh.c.o
[  7%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_sqrt.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_tan.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/r_tanh.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/rewind.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/rdfmt.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/rsfe.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/rsli.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/rsne.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/s_cat.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/s_cmp.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/s_copy.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/s_paus.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/s_rnge.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/s_stop.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/sfe.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/sig_die.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/signal_.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/sue.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/system_.c.o
[  8%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/typesize.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/uio.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/uninit.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/util.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/wref.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/wrtfmt.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/wsfe.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/wsle.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/wsne.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/xwsne.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/z_abs.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/z_cos.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/z_div.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/z_exp.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/z_log.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/z_sin.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/libf2c/z_sqrt.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/AATSR.c.o
[  9%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ABSTRA.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/AEROPROF.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/AEROSO.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/AKTOOL.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ATMREF.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/AVHRR.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/BBM.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/BDM.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/BRDFGRID.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/CHAND.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/CLEARW.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/CSALBR.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/DICA1.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/DICA2.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/DICA3.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/DISCOM.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/DISCRE.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ENVIRO.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/DUST.c.o
[ 10%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/EQUIVWL.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/GAUSS.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/GLI.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/GOES.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/HAPKALBE.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/HAPKBRDF.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/HRV.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/IAPIALBE.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/IAPIBRDF.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/IAPITOOLS.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/INTERP.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ISO.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/KERNEL.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/KERNELPOL.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/LAKEW.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MAS.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MERIS.c.o
[ 11%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/METEO.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/METH2.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/METH1.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/METH3.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/METH4.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/METH5.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/METH6.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MIDSUM.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MIDWIN.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MIE.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MINNALBE.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MINNBRDF.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MOCA1.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MOCA2.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MOCA3.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MOCA4.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MOCA5.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MOCA6.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MODIS.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MODISALBE.c.o
[ 12%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MODISBRDF.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/MSS.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/NIOX1.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/NIOX2.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/NIOX3.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/NIOX4.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/NIOX5.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/NIOX6.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OCEA.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OCEAALBE.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OCEABRDF.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OCEABRDFFAST.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OCEATOOLS.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ODA550.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ODRAYL.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OS.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OSPOL.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OXYG3.c.o
[ 13%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OXYG4.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OXYG5.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OZON1.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/OXYG6.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/PLANPOL.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POLGLIT.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POLDER.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POSGE.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POLNAD.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POSGW.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POSLAN.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POSMTO.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POSNOA.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POSSOL.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/POSSPO.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/PRESSURE.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/PRESPLANE.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/PRINT_ERROR.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/RAHMALBE.c.o
[ 14%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/RAHMBRDF.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ROUJALBE.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ROUJBRDF.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SAND.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SCATRA.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SEAWIFS.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SOLIRR.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SOOT.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SPECINTERP.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SPLIE2.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SPLINE.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SPLIN2.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SPLINT.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SUBSUM.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/STM.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/SUBWIN.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/TM.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/TROPIC.c.o
[ 15%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/TRUNCA.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/US62.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/VARSOL.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/VEGETA.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/VERSALBE.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/VERSBRDF.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/VERSTOOLS.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WALTALBE.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WALTBRDF.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WAVA2.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WATE.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WAVA3.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WAVA4.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WAVA1.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WAVA5.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/WAVA6.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/aaa_com.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/cfresn_com.c.o
[ 16%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/gauss_m__com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/l_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ggg_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ld_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ladak_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/leafin_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/leafout_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/nagout_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/p_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/msrmdata_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/ro_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/sixs_aerbas__com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/sixs_coef__com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/sixs_phase__com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/tauout_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/sixs_polar__com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/6SV1.0B/tauin_com.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/main.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/otb_main6S_function.c.o
[ 17%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/otb_main6S_program_call_function.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/multorder_com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/aeroprof_com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_del__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_ier__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_disc__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/num_quad__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_aer__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_planesim__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_atm__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/mie_in__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_ffu__com.c.o
[ 18%] Building C object Modules/ThirdParty/6S/src/CMakeFiles/otb6S.dir/sixs_test__com.c.o
[ 19%] Linking CXX shared library ../../../../lib/libotbsiftfast.so
[ 19%] Built target otbsiftfast
[ 19%] Built target OTBSiftFast-all
[ 19%] Linking C shared library ../../../../lib/libotb6S.so
[ 19%] Built target otb6S
[ 19%] Built target OTB6S-all
[ 19%] Linking CXX shared library ../../../../lib/libOTBCommon.so
[ 19%] Built target OTBCommon
[ 19%] Generating test/OTBBoostAdaptersHeaderTest1.cxx
[ 19%] Generating test/OTBITKHeaderTest1.cxx
[ 19%] Generating test/OTBCommonHeaderTest2.cxx
[ 19%] Generating test/OTBCommonHeaderTest1.cxx
[ 19%] Generating test/OTBObjectListHeaderTest1.cxx
[ 19%] Generating test/OTBColorMapHeaderTest1.cxx
[ 19%] Generating test/OTBIOXMLHeaderTest1.cxx
[ 19%] Generating test/OTBConvolutionHeaderTest1.cxx
[ 19%] Generating test/OTBTexturesHeaderTest1.cxx
[ 19%] Generating test/OTBMetricsHeaderTest1.cxx
[ 19%] Generating test/OTBWatershedsHeaderTest1.cxx
[ 19%] Generating test/OTBMarkovHeaderTest1.cxx
[ 19%] Generating test/OTBComplexImageHeaderTest1.cxx
[ 19%] Generating test/OTBTimeSeriesHeaderTest1.cxx
[ 19%] Building CXX object Modules/Core/Adapters/CurlAdapters/src/CMakeFiles/OTBCurlAdapters.dir/otbCurlHelper.cxx.o
[ 19%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRFieldWrapper.cxx.o
[ 19%] Building CXX object Modules/Core/Adapters/CurlAdapters/src/CMakeFiles/OTBCurlAdapters.dir/otbCurlHelperStub.cxx.o
[ 19%] Building CXX object Modules/Core/Adapters/CurlAdapters/src/CMakeFiles/OTBCurlAdapters.dir/otbCurlHelperInterface.cxx.o
[ 19%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRLayerWrapper.cxx.o
[ 19%] Building CXX object Modules/FeaturesExtraction/Filtering/Wavelet/src/CMakeFiles/OTBWavelet.dir/otbWaveletGenerator.cxx.o
[ 19%] Building CXX object Modules/Core/Fusion/Fuzzy/src/CMakeFiles/OTBFuzzy.dir/otbFuzzyDescriptorsModelManager.cxx.o
[ 19%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbGeometriesSet.cxx.o
[ 19%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRFeatureWrapper.cxx.o
[ 19%] Building CXX object Modules/FeaturesExtraction/Filtering/Polarimetry/src/CMakeFiles/OTBPolarimetry.dir/otbPolarimetricData.cxx.o
[ 19%] Building CXX object Modules/ThirdParty/ITK/CMakeFiles/OTBITKHeaderTest1.dir/test/OTBITKHeaderTest1.cxx.o
[ 19%] Building CXX object Modules/Learning/Markov/CMakeFiles/OTBMarkovHeaderTest1.dir/test/OTBMarkovHeaderTest1.cxx.o
[ 19%] Building CXX object Modules/Core/ColorMap/CMakeFiles/OTBColorMapHeaderTest1.dir/test/OTBColorMapHeaderTest1.cxx.o
[ 19%] Building CXX object Modules/Core/Common/CMakeFiles/OTBCommonHeaderTest2.dir/test/OTBCommonHeaderTest2.cxx.o
[ 19%] Building CXX object Modules/FeaturesExtraction/Feature/Textures/CMakeFiles/OTBTexturesHeaderTest1.dir/test/OTBTexturesHeaderTest1.cxx.o
[ 19%] Building CXX object Modules/Core/ObjectList/CMakeFiles/OTBObjectListHeaderTest1.dir/test/OTBObjectListHeaderTest1.cxx.o
[ 19%] Building CXX object Modules/Core/Adapters/BoostAdapters/CMakeFiles/OTBBoostAdaptersHeaderTest1.dir/test/OTBBoostAdaptersHeaderTest1.cxx.o
[ 19%] Building CXX object Modules/Core/Convolution/CMakeFiles/OTBConvolutionHeaderTest1.dir/test/OTBConvolutionHeaderTest1.cxx.o
[ 20%] Building CXX object Modules/Core/IO/IOXML/CMakeFiles/OTBIOXMLHeaderTest1.dir/test/OTBIOXMLHeaderTest1.cxx.o
[ 20%] Building CXX object Modules/Core/Common/CMakeFiles/OTBCommonHeaderTest1.dir/test/OTBCommonHeaderTest1.cxx.o
[ 20%] Building CXX object Modules/Segmentation/Watersheds/CMakeFiles/OTBWatershedsHeaderTest1.dir/test/OTBWatershedsHeaderTest1.cxx.o
[ 20%] Building CXX object Modules/FeaturesExtraction/Filtering/TimeSeries/CMakeFiles/OTBTimeSeriesHeaderTest1.dir/test/OTBTimeSeriesHeaderTest1.cxx.o
[ 20%] Building CXX object Modules/Core/ComplexImage/CMakeFiles/OTBComplexImageHeaderTest1.dir/test/OTBComplexImageHeaderTest1.cxx.o
[ 21%] Building CXX object Modules/Segmentation/Metrics/CMakeFiles/OTBMetricsHeaderTest1.dir/test/OTBMetricsHeaderTest1.cxx.o
[ 21%] Linking CXX executable ../../../../bin/OTBTimeSeriesHeaderTest1
[ 21%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRGeometryWrapper.cxx.o
[ 21%] Linking CXX shared library ../../../../../lib/libOTBPolarimetry.so
[ 21%] Linking CXX executable ../../../bin/OTBColorMapHeaderTest1
[ 21%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbGeometriesSource.cxx.o
[ 21%] Linking CXX executable ../../../bin/OTBComplexImageHeaderTest1
[ 21%] Built target OTBPolarimetry
[ 21%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRDriversInit.cxx.o
[ 22%] Linking CXX shared library ../../../../../lib/libOTBFuzzy.so
[ 22%] Linking CXX executable ../../../bin/OTBObjectListHeaderTest1
[ 22%] Built target OTBTimeSeriesHeaderTest1
[ 22%] Generating test/OTBPolarimetryHeaderTest1.cxx
[ 22%] Linking CXX shared library ../../../../../lib/libOTBWavelet.so
[ 22%] Building CXX object Modules/FeaturesExtraction/Filtering/Polarimetry/CMakeFiles/OTBPolarimetryHeaderTest1.dir/test/OTBPolarimetryHeaderTest1.cxx.o
[ 22%] Linking CXX executable ../../../bin/OTBMetricsHeaderTest1
[ 22%] Linking CXX executable ../../../bin/OTBConvolutionHeaderTest1
[ 22%] Built target OTBFuzzy
[ 22%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbGeometriesToGeometriesFilter.cxx.o
[ 22%] Built target OTBComplexImageHeaderTest1
[ 22%] Generating test/OTBFuzzyHeaderTest1.cxx
[ 22%] Built target OTBColorMapHeaderTest1
[ 22%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRDataSourceWrapper.cxx.o
[ 22%] Building CXX object Modules/Core/Fusion/Fuzzy/CMakeFiles/OTBFuzzyHeaderTest1.dir/test/OTBFuzzyHeaderTest1.cxx.o
[ 22%] Linking CXX executable ../../../../bin/OTBTexturesHeaderTest1
[ 22%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRHelpers.cxx.o
[ 22%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbOGRExtendedFilenameToOptions.cxx.o
[ 22%] Linking CXX executable ../../../bin/OTBCommonHeaderTest2
[ 22%] Built target OTBWavelet
[ 22%] Generating test/OTBWaveletHeaderTest1.cxx
[ 22%] Linking CXX executable ../../../bin/OTBWatershedsHeaderTest1
[ 22%] Building CXX object Modules/FeaturesExtraction/Filtering/Wavelet/CMakeFiles/OTBWaveletHeaderTest1.dir/test/OTBWaveletHeaderTest1.cxx.o
[ 22%] Linking CXX shared library ../../../../../lib/libOTBCurlAdapters.so
[ 22%] Linking CXX executable ../../../../bin/OTBIOXMLHeaderTest1
[ 22%] Built target OTBObjectListHeaderTest1
[ 22%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbSpatialReference.cxx.o
[ 22%] Building CXX object Modules/Core/Adapters/GdalAdapters/src/CMakeFiles/OTBGdalAdapters.dir/otbCoordinateTransformation.cxx.o
[ 22%] Linking CXX executable ../../../bin/OTBCommonHeaderTest1
[ 22%] Built target OTBCurlAdapters
[ 22%] Generating test/OTBCurlAdaptersHeaderTest1.cxx
[ 22%] Building CXX object Modules/Core/Adapters/CurlAdapters/CMakeFiles/OTBCurlAdaptersHeaderTest1.dir/test/OTBCurlAdaptersHeaderTest1.cxx.o
[ 22%] Built target OTBMetricsHeaderTest1
[ 22%] Built target OTBConvolutionHeaderTest1
[ 22%] Built target OTBCommonHeaderTest2
[ 22%] Built target OTBTexturesHeaderTest1
[ 22%] Built target OTBCommonHeaderTest1
[ 22%] Linking CXX executable ../../../bin/OTBITKHeaderTest1
[ 22%] Built target OTBWatershedsHeaderTest1
[ 22%] Built target OTBIOXMLHeaderTest1
[ 22%] Linking CXX executable ../../../../bin/OTBFuzzyHeaderTest1
[ 22%] Linking CXX executable ../../../bin/OTBMarkovHeaderTest1
[ 22%] Linking CXX executable ../../../../bin/OTBCurlAdaptersHeaderTest1
[ 22%] Built target OTBITKHeaderTest1
[ 22%] Built target OTBITK-all
[ 22%] Built target OTBFuzzyHeaderTest1
[ 22%] Linking CXX executable ../../../../bin/OTBWaveletHeaderTest1
[ 22%] Built target OTBMarkovHeaderTest1
[ 22%] Built target OTBCurlAdaptersHeaderTest1
[ 22%] Linking CXX executable ../../../../bin/OTBBoostAdaptersHeaderTest1
[ 22%] Built target OTBWaveletHeaderTest1
[ 22%] Built target OTBBoostAdaptersHeaderTest1
[ 22%] Built target OTBBoostAdapters-all
[ 22%] Linking CXX executable ../../../../bin/OTBPolarimetryHeaderTest1
[ 22%] Linking CXX shared library ../../../../../lib/libOTBGdalAdapters.so
[ 22%] Built target OTBPolarimetryHeaderTest1
[ 22%] Built target OTBGdalAdapters
[ 22%] Generating test/OTBGdalAdaptersHeaderTest1.cxx
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbWorldView2ImageMetadataInterface.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbQuickBirdImageMetadataInterface.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbWorldView2ImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbQuickBirdImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbImageMetadataInterfaceBase.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSpotImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSpotImageMetadataInterface.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbDefaultImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSarDefaultImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbOpticalDefaultImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbFormosatImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSpot6ImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbOpticalImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbFormosatImageMetadataInterface.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbOpticalImageMetadataInterface.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbIkonosImageMetadataInterface.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbPleiadesImageMetadataInterfaceFactory.cxx.o
[ 22%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbPleiadesImageMetadataInterface.cxx.o
[ 23%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSpot6ImageMetadataInterface.cxx.o
[ 23%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbIkonosImageMetadataInterfaceFactory.cxx.o
[ 23%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSarImageMetadataInterfaceFactory.cxx.o
[ 23%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSarImageMetadataInterface.cxx.o
[ 24%] Building CXX object Modules/Core/Adapters/GdalAdapters/CMakeFiles/OTBGdalAdaptersHeaderTest1.dir/test/OTBGdalAdaptersHeaderTest1.cxx.o
[ 24%] Linking CXX executable ../../../../bin/OTBGdalAdaptersHeaderTest1
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbTerraSarXSarImageMetadataInterfaceFactory.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbTerraSarXSarImageMetadataInterface.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSentinel1ImageMetadataInterfaceFactory.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSentinel1ImageMetadataInterface.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSentinel1ThermalNoiseLookupData.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSentinel1CalibrationLookupData.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbCosmoImageMetadataInterfaceFactory.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbCosmoImageMetadataInterface.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbRadarsat2ImageMetadataInterfaceFactory.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbRadarsat2ImageMetadataInterface.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbNoDataHelper.cxx.o
[ 24%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbFilterFunctionValues.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbMetaDataKey.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbImageMetadata.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbGeometryMetadata.cxx.o
[ 25%] Built target OTBGdalAdaptersHeaderTest1
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbSARMetadata.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbGeomMetadataSupplier.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbXMLMetadataSupplier.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbMetadataStorageInterface.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbMetadataSupplierInterface.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbDateTime.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/src/CMakeFiles/OTBMetadata.dir/otbDimapMetadataHelper.cxx.o
In file included from /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/istream:41,
                 from /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/sstream:40,
                 from /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/complex:45,
                 from include/boost/container_hash/hash.hpp:33,
                 from include/boost/functional/hash/hash.hpp:6,
                 from include/boost/bimap/relation/mutant_relation.hpp:29,
                 from include/boost/bimap/detail/bimap_core.hpp:38,
                 from include/boost/bimap/bimap.hpp:61,
                 from include/boost/bimap.hpp:13,
                 from /build/source/Modules/Core/Metadata/include/otbMetaDataKey.h:29,
                 from /build/source/Modules/Core/Metadata/include/otbSARMetadata.h:25,
                 from /build/source/Modules/Core/Metadata/src/otbSARMetadata.cxx:21:
In member function 'std::basic_ostream<_CharT, _Traits>::__ostream_type& std::basic_ostream<_CharT, _Traits>::operator<<(double) [with _CharT = char; _Traits = std::char_traits<char>]',
    inlined from 'otb::SARCalib::ToKeywordlist(otb::MetaData::Keywordlist&, const std::string&) const::<lambda(itk::PointSet<double, 2>::Pointer)>' at /build/source/Modules/Core/Metadata/src/otbSARMetadata.cxx:546:30:
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/ostream:232:25: warning: 'pointValue' may be used uninitialized []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;]
  232 |       { return _M_insert(__f); }
      |                ~~~~~~~~~^~~~~
/build/source/Modules/Core/Metadata/src/otbSARMetadata.cxx: In function 'otb::SARCalib::ToKeywordlist(otb::MetaData::Keywordlist&, const std::string&) const::<lambda(itk::PointSet<double, 2>::Pointer)>':
/build/source/Modules/Core/Metadata/src/otbSARMetadata.cxx:539:38: note: 'pointValue' was declared here
  539 |     typename PointSetType::PixelType pointValue;
      |                                      ^~~~~~~~~~
[ 25%] Linking CXX shared library ../../../../lib/libOTBMetadata.so
[ 25%] Built target OTBMetadata
[ 25%] Generating test/OTBMetadataHeaderTest1.cxx
[ 25%] Generating test/OTBMetadataHeaderTest2.cxx
[ 25%] Generating test/OTBImageListHeaderTest1.cxx
[ 25%] Generating test/OTBMajorityVotingHeaderTest1.cxx
[ 25%] Building CXX object Modules/Core/ImageBase/src/CMakeFiles/OTBImageBase.dir/otbImageIOBase.cxx.o
[ 25%] Building CXX object Modules/Core/ImageBase/src/CMakeFiles/OTBImageBase.dir/otbImage.cxx.o
[ 25%] Building CXX object Modules/Core/ImageBase/src/CMakeFiles/OTBImageBase.dir/otbImageCommons.cxx.o
[ 25%] Building CXX object Modules/Core/ImageBase/src/CMakeFiles/OTBImageBase.dir/otbVectorImage.cxx.o
[ 25%] Building CXX object Modules/Core/Fusion/MajorityVoting/CMakeFiles/OTBMajorityVotingHeaderTest1.dir/test/OTBMajorityVotingHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/CMakeFiles/OTBMetadataHeaderTest1.dir/test/OTBMetadataHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/ImageList/CMakeFiles/OTBImageListHeaderTest1.dir/test/OTBImageListHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/Metadata/CMakeFiles/OTBMetadataHeaderTest2.dir/test/OTBMetadataHeaderTest2.cxx.o
[ 25%] Linking CXX executable ../../../bin/OTBMetadataHeaderTest1
[ 25%] Linking CXX executable ../../../bin/OTBImageListHeaderTest1
[ 25%] Linking CXX executable ../../../bin/OTBMetadataHeaderTest2
[ 25%] Linking CXX executable ../../../../bin/OTBMajorityVotingHeaderTest1
[ 25%] Built target OTBMetadataHeaderTest1
[ 25%] Built target OTBMetadataHeaderTest2
[ 25%] Built target OTBImageListHeaderTest1
[ 25%] Built target OTBMajorityVotingHeaderTest1
[ 25%] Linking CXX shared library ../../../../lib/libOTBImageBase.so
[ 25%] Built target OTBImageBase
[ 25%] Generating test/OTBImageBaseHeaderTest1.cxx
[ 25%] Generating test/OTBFunctorHeaderTest1.cxx
[ 25%] Generating test/OTBInterpolationHeaderTest1.cxx
[ 25%] Generating test/OTBAnomalyDetectionHeaderTest1.cxx
[ 25%] Generating test/OTBSmoothingHeaderTest1.cxx
[ 25%] Generating test/OTBSOMHeaderTest1.cxx
[ 25%] Generating test/OTBMorphologicalProfilesHeaderTest1.cxx
[ 25%] Building CXX object Modules/Core/VectorDataBase/src/CMakeFiles/OTBVectorDataBase.dir/otbVectorDataIOBase.cxx.o
[ 25%] Building CXX object Modules/Core/VectorDataBase/src/CMakeFiles/OTBVectorDataBase.dir/otbVectorDataKeywordlist.cxx.o
[ 25%] Building CXX object Modules/Core/Streaming/src/CMakeFiles/OTBStreaming.dir/otbPipelineMemoryPrintCalculator.cxx.o
[ 25%] Building CXX object Modules/Learning/LearningBase/src/CMakeFiles/OTBLearningBase.dir/otbMachineLearningModelFactoryBase.cxx.o
[ 25%] Building CXX object Modules/Segmentation/MorphologicalProfiles/CMakeFiles/OTBMorphologicalProfilesHeaderTest1.dir/test/OTBMorphologicalProfilesHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/Interpolation/CMakeFiles/OTBInterpolationHeaderTest1.dir/test/OTBInterpolationHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/Smoothing/CMakeFiles/OTBSmoothingHeaderTest1.dir/test/OTBSmoothingHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/Functor/CMakeFiles/OTBFunctorHeaderTest1.dir/test/OTBFunctorHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/ImageBase/CMakeFiles/OTBImageBaseHeaderTest1.dir/test/OTBImageBaseHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Hyperspectral/AnomalyDetection/CMakeFiles/OTBAnomalyDetectionHeaderTest1.dir/test/OTBAnomalyDetectionHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Learning/SOM/CMakeFiles/OTBSOMHeaderTest1.dir/test/OTBSOMHeaderTest1.cxx.o
[ 25%] Linking CXX shared library ../../../../lib/libOTBLearningBase.so
[ 25%] Built target OTBLearningBase
[ 25%] Generating test/OTBLearningBaseHeaderTest1.cxx
[ 25%] Generating test/OTBUnsupervisedHeaderTest1.cxx
[ 25%] Generating test/OTBDimensionalityReductionLearningHeaderTest1.cxx
[ 25%] Building CXX object Modules/Learning/Supervised/src/CMakeFiles/OTBSupervised.dir/otbCvRTreesWrapper.cxx.o
[ 25%] Building CXX object Modules/Learning/Supervised/src/CMakeFiles/OTBSupervised.dir/otbExhaustiveExponentialOptimizer.cxx.o
[ 25%] Building CXX object Modules/Learning/LearningBase/CMakeFiles/OTBLearningBaseHeaderTest1.dir/test/OTBLearningBaseHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Learning/Unsupervised/CMakeFiles/OTBUnsupervisedHeaderTest1.dir/test/OTBUnsupervisedHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Learning/DimensionalityReductionLearning/CMakeFiles/OTBDimensionalityReductionLearningHeaderTest1.dir/test/OTBDimensionalityReductionLearningHeaderTest1.cxx.o
[ 25%] Linking CXX shared library ../../../../lib/libOTBVectorDataBase.so
[ 25%] Built target OTBVectorDataBase
[ 25%] Generating test/OTBPathHeaderTest1.cxx
[ 25%] Generating test/OTBVectorDataBaseHeaderTest1.cxx
[ 25%] Generating test/OTBMomentsHeaderTest1.cxx
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbGDALDriverManagerWrapper.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbOGRIOHelper.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbGDALOverviewsBuilder.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbGDALDatasetWrapper.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbGDALImageIO.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbGDALImageIOFactory.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbOGRVectorDataIO.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbOGRVectorDataIOFactory.cxx.o
[ 25%] Building CXX object Modules/Core/Path/CMakeFiles/OTBPathHeaderTest1.dir/test/OTBPathHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/Moments/CMakeFiles/OTBMomentsHeaderTest1.dir/test/OTBMomentsHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/VectorDataBase/CMakeFiles/OTBVectorDataBaseHeaderTest1.dir/test/OTBVectorDataBaseHeaderTest1.cxx.o
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbDEMHandler.cxx.o
[ 25%] Linking CXX executable ../../../bin/OTBAnomalyDetectionHeaderTest1
[ 25%] Linking CXX executable ../../../bin/OTBFunctorHeaderTest1
[ 25%] Linking CXX executable ../../../bin/OTBSmoothingHeaderTest1
[ 25%] Linking CXX executable ../../../bin/OTBSOMHeaderTest1
[ 25%] Linking CXX executable ../../../bin/OTBInterpolationHeaderTest1
[ 25%] Linking CXX shared library ../../../../lib/libOTBSupervised.so
[ 25%] Linking CXX executable ../../../bin/OTBImageBaseHeaderTest1
[ 25%] Built target OTBAnomalyDetectionHeaderTest1
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbGDALImageMetadataInterface.cxx.o
[ 25%] Linking CXX executable ../../../bin/OTBMorphologicalProfilesHeaderTest1
[ 25%] Built target OTBFunctorHeaderTest1
[ 25%] Building CXX object Modules/Core/IO/IOGDAL/src/CMakeFiles/OTBIOGDAL.dir/otbGDALRPCTransformer.cxx.o
[ 25%] Built target OTBSmoothingHeaderTest1
[ 25%] Linking CXX executable ../../../bin/OTBMomentsHeaderTest1
[ 25%] Built target OTBSupervised
[ 26%] Generating test/OTBSupervisedHeaderTest1.cxx
[ 26%] Built target OTBSOMHeaderTest1
[ 26%] Building CXX object Modules/Learning/Supervised/CMakeFiles/OTBSupervisedHeaderTest1.dir/test/OTBSupervisedHeaderTest1.cxx.o
[ 26%] Built target OTBInterpolationHeaderTest1
[ 26%] Built target OTBMorphologicalProfilesHeaderTest1
[ 26%] Built target OTBImageBaseHeaderTest1
[ 26%] Built target OTBMomentsHeaderTest1
[ 27%] Linking CXX executable ../../../bin/OTBLearningBaseHeaderTest1
[ 27%] Linking CXX shared library ../../../../lib/libOTBStreaming.so
[ 27%] Built target OTBStreaming
[ 27%] Generating test/OTBStreamingHeaderTest1.cxx
[ 27%] Generating test/OTBPointSetHeaderTest1.cxx
[ 27%] Generating test/OTBDensityHeaderTest1.cxx
[ 27%] Building CXX object Modules/Core/Density/CMakeFiles/OTBDensityHeaderTest1.dir/test/OTBDensityHeaderTest1.cxx.o
[ 27%] Building CXX object Modules/Core/Streaming/CMakeFiles/OTBStreamingHeaderTest1.dir/test/OTBStreamingHeaderTest1.cxx.o
[ 27%] Building CXX object Modules/Core/PointSet/CMakeFiles/OTBPointSetHeaderTest1.dir/test/OTBPointSetHeaderTest1.cxx.o
[ 27%] Built target OTBLearningBaseHeaderTest1
[ 27%] Linking CXX executable ../../../bin/OTBUnsupervisedHeaderTest1
[ 27%] Linking CXX executable ../../../bin/OTBDimensionalityReductionLearningHeaderTest1
[ 27%] Linking CXX executable ../../../bin/OTBDensityHeaderTest1
[ 27%] Built target OTBUnsupervisedHeaderTest1
[ 27%] Linking CXX executable ../../../bin/OTBVectorDataBaseHeaderTest1
[ 27%] Built target OTBDensityHeaderTest1
[ 27%] Built target OTBDimensionalityReductionLearningHeaderTest1
[ 27%] Built target OTBVectorDataBaseHeaderTest1
[ 27%] Linking CXX executable ../../../bin/OTBPathHeaderTest1
[ 27%] Built target OTBPathHeaderTest1
[ 27%] Linking CXX executable ../../../bin/OTBStreamingHeaderTest1
[ 27%] Built target OTBStreamingHeaderTest1
[ 28%] Linking CXX executable ../../../bin/OTBPointSetHeaderTest1
[ 28%] Built target OTBPointSetHeaderTest1
[ 28%] Linking CXX shared library ../../../../../lib/libOTBIOGDAL.so
[ 28%] Built target OTBIOGDAL
[ 28%] Generating test/OTBIOGDALHeaderTest1.cxx
[ 28%] Building CXX object Modules/Core/Transform/src/CMakeFiles/OTBTransform.dir/otbSarSensorModel.cxx.o
[ 28%] Building CXX object Modules/Core/IO/VectorDataIO/src/CMakeFiles/OTBVectorDataIO.dir/otbVectorDataIOFactory.cxx.o
[ 28%] Building CXX object Modules/Core/Transform/src/CMakeFiles/OTBTransform.dir/otbSensorTransformFactory.cxx.o
[ 28%] Building CXX object Modules/Core/IO/ExtendedFilename/src/CMakeFiles/OTBExtendedFilename.dir/otbExtendedFilenameToWriterOptions.cxx.o
[ 28%] Building CXX object Modules/Core/IO/ExtendedFilename/src/CMakeFiles/OTBExtendedFilename.dir/otbExtendedFilenameToReaderOptions.cxx.o
[ 28%] Building CXX object Modules/Core/Transform/src/CMakeFiles/OTBTransform.dir/otbRPCSolver.cxx.o
[ 28%] Building CXX object Modules/Core/Transform/src/CMakeFiles/OTBTransform.dir/otbSpot5SensorModel.cxx.o
[ 28%] Building CXX object Modules/Core/Transform/src/CMakeFiles/OTBTransform.dir/otbBilinearProjection.cxx.o
[ 28%] Building CXX object Modules/Core/IO/IOGDAL/CMakeFiles/OTBIOGDALHeaderTest1.dir/test/OTBIOGDALHeaderTest1.cxx.o
[ 28%] Linking CXX shared library ../../../../../lib/libOTBVectorDataIO.so
[ 28%] Built target OTBVectorDataIO
[ 28%] Generating test/OTBVectorDataIOHeaderTest1.cxx
[ 28%] Building CXX object Modules/Core/IO/VectorDataIO/CMakeFiles/OTBVectorDataIOHeaderTest1.dir/test/OTBVectorDataIOHeaderTest1.cxx.o
In file included from /build/source/Modules/Core/Transform/include/otbLeastSquareBilinearTransformEstimator.h:153,
                 from /build/source/Modules/Core/Transform/include/otbBilinearProjection.h:27,
                 from /build/source/Modules/Core/Transform/src/otbBilinearProjection.cxx:21:
/build/source/Modules/Core/Transform/include/otbLeastSquareBilinearTransformEstimator.hxx: In instantiation of 'void otb::LeastSquareBilinearTransformEstimator<TPoint>::Compute() [with TPoint = itk::Point<double, 2>]':
/build/source/Modules/Core/Transform/src/otbBilinearProjection.cxx:144:21:   required from here
  144 |    m_LatFit->Compute();
      |    ~~~~~~~~~~~~~~~~~^~
/build/source/Modules/Core/Transform/include/otbLeastSquareBilinearTransformEstimator.hxx:77:9: warning: 'vnl_matrix_fixed<T, num_rows, num_cols>::operator const vnl_matrix_ref<T>() const [with T = double; unsigned int num_rows = 4; unsigned int num_cols = 4]' is deprecated: Implicit cast conversion is dangerous.\nUSE: .as_matrix() or .as_ref() member function for clarity. []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;]
   77 |   inv = vnl_matrix_inverse<double>(Ata);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3/vnl/vnl_matrix_fixed.hxx:9,
                 from /nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3/itkMatrix.h:25,
                 from /build/source/Modules/Core/Transform/include/otbLeastSquareBilinearTransformEstimator.h:26:
/nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3/vnl/vnl_matrix_fixed.h:687:3: note: declared here
  687 |   operator const vnl_matrix_ref<T>() const { return  this->as_ref(); }
      |   ^~~~~~~~
/build/source/Modules/Core/Transform/include/otbLeastSquareBilinearTransformEstimator.hxx:77:39: warning: 'vnl_matrix_inverse<T>::operator vnl_matrix<T>() const [with T = double]' is deprecated: Implicit cast conversion is dangerous.\nUSE: .as_matrix() or .as_ref() member function for clarity. []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;]
   77 |   inv = vnl_matrix_inverse<double>(Ata);
      |                                       ^
In file included from /nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3/itkMatrix.h:27:
/nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3/vnl/algo/vnl_matrix_inverse.h:45:3: note: declared here
   45 |   operator vnl_matrix<T>() const { return this->inverse(); }
      |   ^~~~~~~~
/build/source/Modules/Core/Transform/include/otbLeastSquareBilinearTransformEstimator.hxx:79:41: warning: 'vnl_matrix_fixed<T, num_rows, num_cols>::operator const vnl_matrix_ref<T>() const [with T = double; unsigned int num_rows = 4; unsigned int num_cols = 4]' is deprecated: Implicit cast conversion is dangerous.\nUSE: .as_matrix() or .as_ref() member function for clarity. []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;]
   79 |   soln = vnl_matrix_fixed<double, 4, 4>(vnl_matrix_inverse<double>(Ata)) * Atb;
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3/vnl/vnl_matrix_fixed.h:687:3: note: declared here
  687 |   operator const vnl_matrix_ref<T>() const { return  this->as_ref(); }
      |   ^~~~~~~~
/build/source/Modules/Core/Transform/include/otbLeastSquareBilinearTransformEstimator.hxx:79:10: warning: 'vnl_matrix_inverse<T>::operator vnl_matrix<T>() const [with T = double]' is deprecated: Implicit cast conversion is dangerous.\nUSE: .as_matrix() or .as_ref() member function for clarity. []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;]
   79 |   soln = vnl_matrix_fixed<double, 4, 4>(vnl_matrix_inverse<double>(Ata)) * Atb;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/6zv66vm0ihsa7nb8ig3j9ijndyr8a6b8-itk-5.3.0/include/ITK-5.3/vnl/algo/vnl_matrix_inverse.h:45:3: note: declared here
   45 |   operator vnl_matrix<T>() const { return this->inverse(); }
      |   ^~~~~~~~
[ 28%] Linking CXX executable ../../../bin/OTBSupervisedHeaderTest1
[ 28%] Built target OTBSupervisedHeaderTest1
/build/source/Modules/Core/Transform/src/otbSarSensorModel.cxx: In member function 'void otb::SarSensorModel::LineSampleToWorld(const Point2DType&, Point3DType&) const':
/build/source/Modules/Core/Transform/src/otbSarSensorModel.cxx:353:15: warning: unused variable 'ecefPoint' []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable]8;;]
  353 |   Point3DType ecefPoint;
      |               ^~~~~~~~~
/build/source/Modules/Core/Transform/src/otbSarSensorModel.cxx: In member function 'otb::SarSensorModel::Point3DType otb::SarSensorModel::projToSurface(const otb::GCP&, const Point2DType&, std::function<double(double, double)>) const':
/build/source/Modules/Core/Transform/src/otbSarSensorModel.cxx:717:14: warning: unused variable 'BtF' []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable]8;;]
  717 |   VectorType BtF;
      |              ^~~
[ 28%] Linking CXX executable ../../../../bin/OTBIOGDALHeaderTest1
[ 28%] Linking CXX shared library ../../../../../lib/libOTBExtendedFilename.so
[ 28%] Built target OTBExtendedFilename
[ 28%] Generating test/OTBExtendedFilenameHeaderTest1.cxx
[ 28%] Building CXX object Modules/Core/IO/ImageIO/src/CMakeFiles/OTBImageIO.dir/otbImageIOFactory.cxx.o
[ 28%] Building CXX object Modules/Core/IO/ImageIO/src/CMakeFiles/OTBImageIO.dir/otbImageFileReader.cxx.o
[ 28%] Building CXX object Modules/Core/IO/ImageIO/src/CMakeFiles/OTBImageIO.dir/otbMultiImageFileWriter.cxx.o
[ 28%] Building CXX object Modules/Core/IO/ImageIO/src/CMakeFiles/OTBImageIO.dir/otbImageFileWriter.cxx.o
[ 28%] Building CXX object Modules/Core/IO/ImageIO/src/CMakeFiles/OTBImageIO.dir/otbImageFileReaderException.cxx.o
[ 28%] Building CXX object Modules/Core/IO/ExtendedFilename/CMakeFiles/OTBExtendedFilenameHeaderTest1.dir/test/OTBExtendedFilenameHeaderTest1.cxx.o
[ 28%] Built target OTBIOGDALHeaderTest1
[ 29%] Linking CXX executable ../../../../bin/OTBVectorDataIOHeaderTest1
[ 29%] Built target OTBVectorDataIOHeaderTest1
[ 29%] Linking CXX executable ../../../../bin/OTBExtendedFilenameHeaderTest1
[ 29%] Linking CXX shared library ../../../../lib/libOTBTransform.so
[ 29%] Built target OTBExtendedFilenameHeaderTest1
[ 29%] Built target OTBTransform
[ 29%] Generating test/OTBDescriptorsHeaderTest1.cxx
[ 29%] Generating test/OTBTransformHeaderTest1.cxx
[ 29%] Building CXX object Modules/Core/ImageManipulation/src/CMakeFiles/OTBImageManipulation.dir/otbStreamingShrinkImageFilter.cxx.o
[ 29%] Building CXX object Modules/Core/Descriptors/CMakeFiles/OTBDescriptorsHeaderTest1.dir/test/OTBDescriptorsHeaderTest1.cxx.o
[ 30%] Building CXX object Modules/Core/Transform/CMakeFiles/OTBTransformHeaderTest1.dir/test/OTBTransformHeaderTest1.cxx.o
[ 30%] Linking CXX shared library ../../../../lib/libOTBImageManipulation.so
[ 30%] Built target OTBImageManipulation
[ 30%] Generating test/OTBImageManipulationHeaderTest1.cxx
[ 30%] Generating test/OTBImageManipulationHeaderTest2.cxx
[ 30%] Generating test/OTBVectorDataManipulationHeaderTest1.cxx
[ 30%] Generating test/OTBLabelMapHeaderTest1.cxx
[ 30%] Generating test/OTBConversionHeaderTest1.cxx
[ 30%] Generating test/OTBMosaicHeaderTest1.cxx
[ 30%] Generating test/OTBContrastHeaderTest1.cxx
[ 30%] Generating test/OTBImageNoiseHeaderTest1.cxx
[ 30%] Generating test/OTBIndicesHeaderTest1.cxx
[ 31%] Generating test/OTBDEMHeaderTest1.cxx
[ 31%] Generating test/OTBLabellingHeaderTest1.cxx
[ 31%] Generating test/OTBSARCalibrationHeaderTest1.cxx
[ 31%] Generating test/OTBCloudDetectionHeaderTest1.cxx
[ 31%] Generating test/OTBCornerHeaderTest1.cxx
[ 31%] Generating test/OTBLandSatClassifierHeaderTest1.cxx
[ 31%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbAeronetData.cxx.o
[ 31%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbAtmosphericCorrectionParameters.cxx.o
[ 31%] Building CXX object Modules/FeaturesExtraction/Filtering/MathParser/src/CMakeFiles/OTBMathParser.dir/otbParser.cxx.o
[ 31%] Building CXX object Modules/Core/Projection/src/CMakeFiles/OTBProjection.dir/otbGeometriesProjectionFilter.cxx.o
[ 31%] Building CXX object Modules/Segmentation/Labelling/CMakeFiles/OTBLabellingHeaderTest1.dir/test/OTBLabellingHeaderTest1.cxx.o
[ 31%] Building CXX object Modules/Core/Conversion/CMakeFiles/OTBConversionHeaderTest1.dir/test/OTBConversionHeaderTest1.cxx.o
[ 32%] Building CXX object Modules/Core/Mosaic/CMakeFiles/OTBMosaicHeaderTest1.dir/test/OTBMosaicHeaderTest1.cxx.o
[ 32%] Building CXX object Modules/Core/Indices/CMakeFiles/OTBIndicesHeaderTest1.dir/test/OTBIndicesHeaderTest1.cxx.o
[ 32%] Building CXX object Modules/FeaturesExtraction/Filtering/ImageNoise/CMakeFiles/OTBImageNoiseHeaderTest1.dir/test/OTBImageNoiseHeaderTest1.cxx.o
[ 32%] Building CXX object Modules/FeaturesExtraction/Feature/Corner/CMakeFiles/OTBCornerHeaderTest1.dir/test/OTBCornerHeaderTest1.cxx.o
[ 32%] Building CXX object Modules/Core/ImageManipulation/CMakeFiles/OTBImageManipulationHeaderTest2.dir/test/OTBImageManipulationHeaderTest2.cxx.o
[ 33%] Building CXX object Modules/FeaturesExtraction/Filtering/Contrast/CMakeFiles/OTBContrastHeaderTest1.dir/test/OTBContrastHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/SAR/SARCalibration/CMakeFiles/OTBSARCalibrationHeaderTest1.dir/test/OTBSARCalibrationHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/Core/LabelMap/CMakeFiles/OTBLabelMapHeaderTest1.dir/test/OTBLabelMapHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/Core/ImageManipulation/CMakeFiles/OTBImageManipulationHeaderTest1.dir/test/OTBImageManipulationHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/Core/DEM/CMakeFiles/OTBDEMHeaderTest1.dir/test/OTBDEMHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/FeaturesExtraction/CloudDetection/CMakeFiles/OTBCloudDetectionHeaderTest1.dir/test/OTBCloudDetectionHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/Learning/LandSatClassifier/CMakeFiles/OTBLandSatClassifierHeaderTest1.dir/test/OTBLandSatClassifierHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/Core/VectorDataManipulation/CMakeFiles/OTBVectorDataManipulationHeaderTest1.dir/test/OTBVectorDataManipulationHeaderTest1.cxx.o
[ 33%] Building CXX object Modules/Core/Projection/src/CMakeFiles/OTBProjection.dir/otbPleiadesPToXSAffineTransformCalculator.cxx.o
[ 33%] Linking CXX executable ../../../bin/OTBDescriptorsHeaderTest1
[ 34%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbWavelengthSpectralBands.cxx.o
[ 34%] Linking CXX executable ../../../bin/OTBLandSatClassifierHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBTransformHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBCloudDetectionHeaderTest1
[ 34%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbSpectralSensitivityReader.cxx.o
[ 34%] Linking CXX shared library ../../../../../lib/libOTBMathParser.so
[ 34%] Built target OTBDescriptorsHeaderTest1
[ 34%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbAeronetFileReader.cxx.o
[ 34%] Linking CXX executable ../../../../bin/OTBImageNoiseHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBIndicesHeaderTest1
In file included from /build/source/build/Modules/Core/Mosaic/test/OTBMosaicHeaderTest1.cxx:23:
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h: In constructor 'otb::Functor::RGB2LAB<TInput, TOutput>::RGB2LAB()':
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:61:22: error: there are no arguments to 'vcl_sqrt' that depend on a template parameter, so a declaration of 'vcl_sqrt' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
   61 |     D1[0][0] = 1.0 / vcl_sqrt(3.0);
      |                      ^~~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:61:22: note: (if you use ']8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;', G++ will accept your code, but allowing the use of an undeclared name is deprecated)
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:62:22: error: there are no arguments to 'vcl_sqrt' that depend on a template parameter, so a declaration of 'vcl_sqrt' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
   62 |     D1[1][1] = 1.0 / vcl_sqrt(6.0);
      |                      ^~~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:63:22: error: there are no arguments to 'vcl_sqrt' that depend on a template parameter, so a declaration of 'vcl_sqrt' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
   63 |     D1[2][2] = 1.0 / vcl_sqrt(2.0);
      |                      ^~~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h: In member function 'TOutput otb::Functor::RGB2LAB<TInput, TOutput>::operator()(const TInput&) const':
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:108:26: error: there are no arguments to 'vcl_log' that depend on a template parameter, so a declaration of 'vcl_log' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  108 |     const double log10 = vcl_log(10);
      |                          ^~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:109:26: error: there are no arguments to 'vcl_log' that depend on a template parameter, so a declaration of 'vcl_log' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  109 |     lms[0][0]          = vcl_log(lms[0][0]) / log10;
      |                          ^~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:110:26: error: there are no arguments to 'vcl_log' that depend on a template parameter, so a declaration of 'vcl_log' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  110 |     lms[1][0]          = vcl_log(lms[1][0]) / log10;
      |                          ^~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:111:26: error: there are no arguments to 'vcl_log' that depend on a template parameter, so a declaration of 'vcl_log' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  111 |     lms[2][0]          = vcl_log(lms[2][0]) / log10;
      |                          ^~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h: In constructor 'otb::Functor::LAB2RGB<TInput, TOutput>::LAB2RGB()':
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:162:22: error: there are no arguments to 'vcl_sqrt' that depend on a template parameter, so a declaration of 'vcl_sqrt' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  162 |     D1[0][0] = 1.0 / vcl_sqrt(3.0);
      |                      ^~~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:163:22: error: there are no arguments to 'vcl_sqrt' that depend on a template parameter, so a declaration of 'vcl_sqrt' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  163 |     D1[1][1] = 1.0 / vcl_sqrt(6.0);
      |                      ^~~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:164:22: error: there are no arguments to 'vcl_sqrt' that depend on a template parameter, so a declaration of 'vcl_sqrt' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  164 |     D1[2][2] = 1.0 / vcl_sqrt(2.0);
      |                      ^~~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h: In member function 'TOutput otb::Functor::LAB2RGB<TInput, TOutput>::operator()(const TInput&) const':
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:207:17: error: there are no arguments to 'vcl_pow' that depend on a template parameter, so a declaration of 'vcl_pow' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  207 |     lms[0][0] = vcl_pow(10.0, lms[0][0]);
      |                 ^~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:208:17: error: there are no arguments to 'vcl_pow' that depend on a template parameter, so a declaration of 'vcl_pow' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  208 |     lms[1][0] = vcl_pow(10.0, lms[1][0]);
      |                 ^~~~~~~
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:209:17: error: there are no arguments to 'vcl_pow' that depend on a template parameter, so a declaration of 'vcl_pow' must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
  209 |     lms[2][0] = vcl_pow(10.0, lms[2][0]);
      |                 ^~~~~~~
[ 34%] Built target OTBLandSatClassifierHeaderTest1
[ 34%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbSIXSTraits.cxx.o
[ 34%] Built target OTBMathParser
[ 34%] Generating test/OTBMathParserHeaderTest1.cxx
[ 34%] Building CXX object Modules/FeaturesExtraction/Filtering/MathParser/CMakeFiles/OTBMathParserHeaderTest1.dir/test/OTBMathParserHeaderTest1.cxx.o
[ 34%] Built target OTBTransformHeaderTest1
[ 34%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbAtmosphericRadiativeTerms.cxx.o
[ 34%] Built target OTBCloudDetectionHeaderTest1
[ 34%] Generating test/OTBDempsterShaferHeaderTest1.cxx
[ 34%] Building CXX object Modules/Core/OpticalCalibration/src/CMakeFiles/OTBOpticalCalibration.dir/otbImageMetadataCorrectionParameters.cxx.o
[ 34%] Building CXX object Modules/Learning/DempsterShafer/CMakeFiles/OTBDempsterShaferHeaderTest1.dir/test/OTBDempsterShaferHeaderTest1.cxx.o
[ 34%] Built target OTBImageNoiseHeaderTest1
[ 34%] Built target OTBIndicesHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBLabellingHeaderTest1
[ 34%] Built target OTBLabellingHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBContrastHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBMathParserHeaderTest1
[ 34%] Built target OTBContrastHeaderTest1
make[2]: *** [Modules/Core/Mosaic/CMakeFiles/OTBMosaicHeaderTest1.dir/build.make:83: Modules/Core/Mosaic/CMakeFiles/OTBMosaicHeaderTest1.dir/test/OTBMosaicHeaderTest1.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:11804: Modules/Core/Mosaic/CMakeFiles/OTBMosaicHeaderTest1.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 34%] Linking CXX executable ../../../bin/OTBImageManipulationHeaderTest1
[ 34%] Built target OTBMathParserHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBImageManipulationHeaderTest2
[ 34%] Linking CXX executable ../../../bin/OTBLabelMapHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBSARCalibrationHeaderTest1
[ 34%] Built target OTBImageManipulationHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBDEMHeaderTest1
[ 34%] Built target OTBImageManipulationHeaderTest2
[ 34%] Built target OTBLabelMapHeaderTest1
[ 34%] Built target OTBSARCalibrationHeaderTest1
[ 34%] Built target OTBDEMHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBDempsterShaferHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBOpticalCalibration.so
[ 34%] Linking CXX executable ../../../bin/OTBConversionHeaderTest1
[ 34%] Built target OTBOpticalCalibration
[ 34%] Built target OTBDempsterShaferHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBVectorDataManipulationHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBCornerHeaderTest1
[ 34%] Built target OTBConversionHeaderTest1
[ 34%] Built target OTBVectorDataManipulationHeaderTest1
[ 34%] Built target OTBCornerHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBProjection.so
[ 34%] Built target OTBProjection
[ 35%] Linking CXX shared library ../../../../../lib/libOTBImageIO.so
[ 35%] Built target OTBImageIO
make: *** [Makefile:166: all] Error 2
```
