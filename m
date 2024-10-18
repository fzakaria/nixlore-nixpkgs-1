From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sdrangel
Date: Fri, 18 Oct 2024 05:02:26 +0000
Message-ID: <349450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349450
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *sdrangel*

### Build log
```
[1620/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemodsettings.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsettings.cpp:22:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1621/3272] Building CXX object plugins/channelrx/demodatv/CMakeFiles/demodatv.dir/atvdemodplugin.cpp.o
[1622/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemodwebapiadapter.cpp.o
[1623/3272] Building CXX object plugins/channelrx/demodatv/CMakeFiles/demodatv.dir/atvdemodgui.cpp.o
[1624/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/demoddatv_autogen/mocs_compilation.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/EWIEGA46WW/../../../../../../plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/EWIEGA46WW/../../../../../../plugins/channelrx/demoddatv/datvdemodsink.h:27,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/EWIEGA46WW/../../../../../../plugins/channelrx/demoddatv/datvdemodbaseband.h:31,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/EWIEGA46WW/moc_datvdemodbaseband.cpp:10,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/mocs_compilation.cpp:2:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
In file included from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:26,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/ldpcworker.h:24,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/moc_ldpcworker.cpp:10,
                 from /build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/mocs_compilation.cpp:9:
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:69:22: warning: variable length array 'mags' is used [-Wvla]
   69 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:69:33: warning: variable length array 'mins' is used [-Wvla]
   69 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:74:22: warning: variable length array 'signs' is used [-Wvla]
   74 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<float, UPDATE>::finalp(float*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:120:23: warning: variable length array 'mags' is used [-Wvla]
  120 |                 float mags[cnt], mins[cnt];
      |                       ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:120:34: warning: variable length array 'mins' is used [-Wvla]
  120 |                 float mags[cnt], mins[cnt];
      |                                  ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:125:21: warning: variable length array 'signs' is used [-Wvla]
  125 |                 int signs[cnt];
      |                     ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<signed char, UPDATE>::finalp(int8_t*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:196:24: warning: variable length array 'mags' is used [-Wvla]
  196 |                 int8_t mags[cnt], mins[cnt];
      |                        ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:196:35: warning: variable length array 'mins' is used [-Wvla]
  196 |                 int8_t mags[cnt], mins[cnt];
      |                                   ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:201:24: warning: variable length array 'signs' is used [-Wvla]
  201 |                 int8_t signs[cnt];
      |                        ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<TYPE, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:241:22: warning: variable length array 'mags' is used [-Wvla]
  241 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:241:33: warning: variable length array 'mins' is used [-Wvla]
  241 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:246:22: warning: variable length array 'signs' is used [-Wvla]
  246 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<signed char, UPDATE, FACTOR>::finalp(int8_t*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:318:24: warning: variable length array 'mags' is used [-Wvla]
  318 |                 int8_t mags[cnt], mins[cnt];
      |                        ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:318:35: warning: variable length array 'mins' is used [-Wvla]
  318 |                 int8_t mags[cnt], mins[cnt];
      |                                   ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:323:24: warning: variable length array 'signs' is used [-Wvla]
  323 |                 int8_t signs[cnt];
      |                        ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<TYPE, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:379:22: warning: variable length array 'tmp' is used [-Wvla]
  379 |                 TYPE tmp[cnt];
      |                      ^~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<float, UPDATE, FACTOR>::finalp(float*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:435:23: warning: variable length array 'tmp' is used [-Wvla]
  435 |                 float tmp[cnt];
      |                       ^~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<signed char, UPDATE, FACTOR>::finalp(int8_t*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:532:24: warning: variable length array 'tmp' is used [-Wvla]
  532 |                 int8_t tmp[cnt];
      |                        ^~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::LogDomainSPA<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:577:22: warning: variable length array 'mags' is used [-Wvla]
  577 |                 TYPE mags[cnt], sums[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:577:33: warning: variable length array 'sums' is used [-Wvla]
  577 |                 TYPE mags[cnt], sums[cnt];
      |                                 ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:582:22: warning: variable length array 'signs' is used [-Wvla]
  582 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::LambdaMinAlgorithm<TYPE, UPDATE, LAMBDA>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:629:22: warning: variable length array 'mags' is used [-Wvla]
  629 |                 Pair mags[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:634:22: warning: variable length array 'sums' is used [-Wvla]
  634 |                 TYPE sums[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:648:22: warning: variable length array 'signs' is used [-Wvla]
  648 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::SumProductAlgorithm<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:693:22: warning: variable length array 'in' is used [-Wvla]
  693 |                 TYPE in[cnt], out[cnt];
      |                      ^~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/generic.h:693:31: warning: variable length array 'out' is used [-Wvla]
  693 |                 TYPE in[cnt], out[cnt];
      |                               ^~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:63:22: warning: variable length array 'mags' is used [-Wvla]
   63 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:63:33: warning: variable length array 'mins' is used [-Wvla]
   63 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:68:22: warning: variable length array 'signs' is used [-Wvla]
   68 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumAlgorithm<ldpctool::SIMD<signed char, WIDTH>, UPDATE>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:127:22: warning: variable length array 'mags' is used [-Wvla]
  127 |                 TYPE mags[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:191:22: warning: variable length array 'mags' is used [-Wvla]
  191 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:191:33: warning: variable length array 'mins' is used [-Wvla]
  191 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:196:22: warning: variable length array 'signs' is used [-Wvla]
  196 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<ldpctool::SIMD<signed char, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:256:22: warning: variable length array 'mags' is used [-Wvla]
  256 |                 TYPE mags[cnt];
      |                      ^~~~
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumCAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/PBPXY63I63/../../../../../../plugins/channelrx/demoddatv/ldpctool/algorithms.h:336:22: warning: variable length array 'tmp' is used [-Wvla]
  336 |                 TYPE tmp[cnt];
      |                      ^~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1625/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemodplugin.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsink.h:27,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodbaseband.h:31,
                 from /build/source/plugins/channelrx/demoddatv/datvdemod.h:34,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodgui.h:30,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodplugin.cpp:26:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1626/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemodreport.cpp.o
[1627/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvideostream.cpp.o
[1628/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemod.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsink.h:27,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodbaseband.h:31,
                 from /build/source/plugins/channelrx/demoddatv/datvdemod.h:34,
                 from /build/source/plugins/channelrx/demoddatv/datvdemod.cpp:36:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1629/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvudpstream.cpp.o
[1630/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/leansdr/filtergen.cpp.o
[1631/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/leansdr/framework.cpp.o
[1632/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/leansdr/dvb.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.cpp:17:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1633/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemodgui.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsink.h:27,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodbaseband.h:31,
                 from /build/source/plugins/channelrx/demoddatv/datvdemod.h:34,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodgui.h:30,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodgui.cpp:42:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1634/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/leansdr/math.cpp.o
[1635/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/leansdr/sdr.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/sdr.cpp:17:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1636/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvideorender.cpp.o
FAILED: plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvideorender.cpp.o 
/nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/g++ -DAPPLICATION_NAME=\"SDRangel\" -DARCHITECTURE_x86_64 -DCOMPANY=\"f4exb\" -DCOPYRIGHT="\"Copyright (c) 2019 Edouard Griffiths. All rights reserved.\"" -DHAS_FT8 -DHAS_LIMERFEUSB -DHAS_WDSP -DIDENTIFIER=\"com.f4exb.SDRangel\" -DLIB=\"lib\" -DLINUX -DQT_CORE_LIB -DQT_GUI_LIB -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_DEBUG_OUTPUT -DQT_OPENGL_LIB -DQT_POSITIONING_LIB -DQT_WEBSOCKETS_LIB -DQT_WIDGETS_LIB -DSDRANGEL_LIB_VERSION=\"7.22.0\" -DSDRANGEL_VERSION=\"7.22.0\" -DSDR_RX_SAMPLE_24BIT -DUSE_SSE2 -Ddemoddatv_EXPORTS -I/build/source/build/plugins/channelrx/demoddatv -I/build/source/plugins/channelrx/demoddatv -I/build/source/build/plugins/channelrx/demoddatv/demoddatv_autogen/include -I/build/source/sdrbase -I/build/source/exports -I/build/source/sdrgui -I/build/source/swagger/sdrangel/code/qt5/client -isystem /nix/store/35n2x3dnj168hd312szccii6w028syb8-qtbase-5.15.15-dev/include/QtCore -isystem /nix/store/35n2x3dnj168hd312szccii6w028syb8-qtbase-5.15.15-dev/./mkspecs/linux-g++ -isystem /nix/store/35n2x3dnj168hd312szccii6w028syb8-qtbase-5.15.15-dev/include/QtWidgets -isystem /nix/store/35n2x3dnj168hd312szccii6w028syb8-qtbase-5.15.15-dev/include/QtGui -isystem /nix/store/mdf5kqp3068663bkd97kya1n81x4bqna-qtmultimedia-5.15.15-dev/include/QtMultimedia -isystem /nix/store/35n2x3dnj168hd312szccii6w028syb8-qtbase-5.15.15-dev/include/QtNetwork -isystem /nix/store/mdf5kqp3068663bkd97kya1n81x4bqna-qtmultimedia-5.15.15-dev/include/QtMultimediaWidgets -isystem /nix/store/0ipw0qvly3giv5y1l1bsh0p7a8fiby3h-qtwebsockets-5.15.15-dev/include/QtWebSockets -isystem /nix/store/gcabpg2wikprnbs0jslpvwk9j5axrxp9-qtlocation-5.15.15-dev/include/QtPositioning -isystem /nix/store/35n2x3dnj168hd312szccii6w028syb8-qtbase-5.15.15-dev/include/QtOpenGL -O3 -DNDEBUG -std=c++14 -flto=auto -fno-fat-lto-objects -fPIC -march=native -Wall -Wextra -Wvla -Woverloaded-virtual -Wno-inconsistent-missing-override -ffast-math -fno-finite-math-only -ftree-vectorize -fPIC -MD -MT plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvideorender.cpp.o -MF plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvideorender.cpp.o.d -o plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvideorender.cpp.o -c /build/source/plugins/channelrx/demoddatv/datvideorender.cpp
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp: In member function 'bool DATVideoRender::preprocessStream()':
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp:282:46: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channels'
  282 |     m_metaData.Channels = m_videoDecoderCtx->channels;
      |                                              ^~~~~~~~
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp:308:48: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channels'
  308 |         << " channels: " << m_audioDecoderCtx->channels
      |                                                ^~~~~~~~
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp:309:54: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channel_layout'; did you mean 'ch_layout'?
  309 |         << " channel_layout: " << m_audioDecoderCtx->channel_layout
      |                                                      ^~~~~~~~~~~~~~
      |                                                      ch_layout
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp: In member function 'void DATVideoRender::setResampler()':
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp:628:72: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channels'
  628 |     av_opt_set_int(m_audioSWR, "in_channel_count",  m_audioDecoderCtx->channels, 0);
      |                                                                        ^~~~~~~~
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp:630:73: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channel_layout'; did you mean 'ch_layout'?
  630 |     av_opt_set_int(m_audioSWR, "in_channel_layout",  m_audioDecoderCtx->channel_layout, 0);
      |                                                                         ^~~~~~~~~~~~~~
      |                                                                         ch_layout
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp:640:57: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channels'
  640 |         << " in_channel_count: " <<  m_audioDecoderCtx->channels
      |                                                         ^~~~~~~~
/build/source/plugins/channelrx/demoddatv/datvideorender.cpp:642:58: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channel_layout'; did you mean 'ch_layout'?
  642 |         << " in_channel_layout: " <<  m_audioDecoderCtx->channel_layout
      |                                                          ^~~~~~~~~~~~~~
      |                                                          ch_layout
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1637/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdvbs2ldpcdialog.cpp.o
[1638/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/ldpctool/tables_handler.cpp.o
[1639/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/ldpctool/ldpcworker.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:26,
                 from /build/source/plugins/channelrx/demoddatv/ldpctool/ldpcworker.h:24,
                 from /build/source/plugins/channelrx/demoddatv/ldpctool/ldpcworker.cpp:42:
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:69:22: warning: variable length array 'mags' is used [-Wvla]
   69 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:69:33: warning: variable length array 'mins' is used [-Wvla]
   69 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:74:22: warning: variable length array 'signs' is used [-Wvla]
   74 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<float, UPDATE>::finalp(float*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:120:23: warning: variable length array 'mags' is used [-Wvla]
  120 |                 float mags[cnt], mins[cnt];
      |                       ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:120:34: warning: variable length array 'mins' is used [-Wvla]
  120 |                 float mags[cnt], mins[cnt];
      |                                  ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:125:21: warning: variable length array 'signs' is used [-Wvla]
  125 |                 int signs[cnt];
      |                     ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<signed char, UPDATE>::finalp(int8_t*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:196:24: warning: variable length array 'mags' is used [-Wvla]
  196 |                 int8_t mags[cnt], mins[cnt];
      |                        ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:196:35: warning: variable length array 'mins' is used [-Wvla]
  196 |                 int8_t mags[cnt], mins[cnt];
      |                                   ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:201:24: warning: variable length array 'signs' is used [-Wvla]
  201 |                 int8_t signs[cnt];
      |                        ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<TYPE, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:241:22: warning: variable length array 'mags' is used [-Wvla]
  241 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:241:33: warning: variable length array 'mins' is used [-Wvla]
  241 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:246:22: warning: variable length array 'signs' is used [-Wvla]
  246 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<signed char, UPDATE, FACTOR>::finalp(int8_t*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:318:24: warning: variable length array 'mags' is used [-Wvla]
  318 |                 int8_t mags[cnt], mins[cnt];
      |                        ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:318:35: warning: variable length array 'mins' is used [-Wvla]
  318 |                 int8_t mags[cnt], mins[cnt];
      |                                   ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:323:24: warning: variable length array 'signs' is used [-Wvla]
  323 |                 int8_t signs[cnt];
      |                        ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<TYPE, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:379:22: warning: variable length array 'tmp' is used [-Wvla]
  379 |                 TYPE tmp[cnt];
      |                      ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<float, UPDATE, FACTOR>::finalp(float*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:435:23: warning: variable length array 'tmp' is used [-Wvla]
  435 |                 float tmp[cnt];
      |                       ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<signed char, UPDATE, FACTOR>::finalp(int8_t*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:532:24: warning: variable length array 'tmp' is used [-Wvla]
  532 |                 int8_t tmp[cnt];
      |                        ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::LogDomainSPA<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:577:22: warning: variable length array 'mags' is used [-Wvla]
  577 |                 TYPE mags[cnt], sums[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:577:33: warning: variable length array 'sums' is used [-Wvla]
  577 |                 TYPE mags[cnt], sums[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:582:22: warning: variable length array 'signs' is used [-Wvla]
  582 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::LambdaMinAlgorithm<TYPE, UPDATE, LAMBDA>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:629:22: warning: variable length array 'mags' is used [-Wvla]
  629 |                 Pair mags[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:634:22: warning: variable length array 'sums' is used [-Wvla]
  634 |                 TYPE sums[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:648:22: warning: variable length array 'signs' is used [-Wvla]
  648 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::SumProductAlgorithm<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:693:22: warning: variable length array 'in' is used [-Wvla]
  693 |                 TYPE in[cnt], out[cnt];
      |                      ^~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:693:31: warning: variable length array 'out' is used [-Wvla]
  693 |                 TYPE in[cnt], out[cnt];
      |                               ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:63:22: warning: variable length array 'mags' is used [-Wvla]
   63 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:63:33: warning: variable length array 'mins' is used [-Wvla]
   63 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:68:22: warning: variable length array 'signs' is used [-Wvla]
   68 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumAlgorithm<ldpctool::SIMD<signed char, WIDTH>, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:127:22: warning: variable length array 'mags' is used [-Wvla]
  127 |                 TYPE mags[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:191:22: warning: variable length array 'mags' is used [-Wvla]
  191 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:191:33: warning: variable length array 'mins' is used [-Wvla]
  191 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:196:22: warning: variable length array 'signs' is used [-Wvla]
  196 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<ldpctool::SIMD<signed char, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:256:22: warning: variable length array 'mags' is used [-Wvla]
  256 |                 TYPE mags[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumCAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:336:22: warning: variable length array 'tmp' is used [-Wvla]
  336 |                 TYPE tmp[cnt];
      |                      ^~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1640/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemodbaseband.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsink.h:27,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodbaseband.h:31,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodbaseband.cpp:26:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
[1641/3272] Building CXX object plugins/channeltx/modpsk31/CMakeFiles/modpsk31.dir/modpsk31_autogen/mocs_compilation.cpp.o
[1642/3272] Building CXX object plugins/channeltx/modpsk31/CMakeFiles/modpsk31.dir/psk31mod.cpp.o
[1643/3272] Building CXX object plugins/channelrx/demoddatv/CMakeFiles/demoddatv.dir/datvdemodsink.cpp.o
In file included from /build/source/plugins/channelrx/demoddatv/leansdr/convolutional.h:24,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvb.h:43,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsink.h:27,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:20:
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h: In member function 'void leansdr::spectrum<T, NFFT>::do_spectrum()':
/build/source/plugins/channelrx/demoddatv/leansdr/sdr.h:2107:25: warning: variable length array 'data' is used [-Wvla]
 2107 |         std::complex<T> data[fft.n];
      |                         ^~~~
In file included from /build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:26,
                 from /build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:72,
                 from /build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:22:
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:69:22: warning: variable length array 'mags' is used [-Wvla]
   69 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:69:33: warning: variable length array 'mins' is used [-Wvla]
   69 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:74:22: warning: variable length array 'signs' is used [-Wvla]
   74 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<float, UPDATE>::finalp(float*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:120:23: warning: variable length array 'mags' is used [-Wvla]
  120 |                 float mags[cnt], mins[cnt];
      |                       ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:120:34: warning: variable length array 'mins' is used [-Wvla]
  120 |                 float mags[cnt], mins[cnt];
      |                                  ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:125:21: warning: variable length array 'signs' is used [-Wvla]
  125 |                 int signs[cnt];
      |                     ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumAlgorithm<signed char, UPDATE>::finalp(int8_t*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:196:24: warning: variable length array 'mags' is used [-Wvla]
  196 |                 int8_t mags[cnt], mins[cnt];
      |                        ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:196:35: warning: variable length array 'mins' is used [-Wvla]
  196 |                 int8_t mags[cnt], mins[cnt];
      |                                   ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:201:24: warning: variable length array 'signs' is used [-Wvla]
  201 |                 int8_t signs[cnt];
      |                        ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<TYPE, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:241:22: warning: variable length array 'mags' is used [-Wvla]
  241 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:241:33: warning: variable length array 'mins' is used [-Wvla]
  241 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:246:22: warning: variable length array 'signs' is used [-Wvla]
  246 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<signed char, UPDATE, FACTOR>::finalp(int8_t*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:318:24: warning: variable length array 'mags' is used [-Wvla]
  318 |                 int8_t mags[cnt], mins[cnt];
      |                        ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:318:35: warning: variable length array 'mins' is used [-Wvla]
  318 |                 int8_t mags[cnt], mins[cnt];
      |                                   ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:323:24: warning: variable length array 'signs' is used [-Wvla]
  323 |                 int8_t signs[cnt];
      |                        ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<TYPE, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:379:22: warning: variable length array 'tmp' is used [-Wvla]
  379 |                 TYPE tmp[cnt];
      |                      ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<float, UPDATE, FACTOR>::finalp(float*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:435:23: warning: variable length array 'tmp' is used [-Wvla]
  435 |                 float tmp[cnt];
      |                       ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::MinSumCAlgorithm<signed char, UPDATE, FACTOR>::finalp(int8_t*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:532:24: warning: variable length array 'tmp' is used [-Wvla]
  532 |                 int8_t tmp[cnt];
      |                        ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::LogDomainSPA<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:577:22: warning: variable length array 'mags' is used [-Wvla]
  577 |                 TYPE mags[cnt], sums[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:577:33: warning: variable length array 'sums' is used [-Wvla]
  577 |                 TYPE mags[cnt], sums[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:582:22: warning: variable length array 'signs' is used [-Wvla]
  582 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::LambdaMinAlgorithm<TYPE, UPDATE, LAMBDA>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:629:22: warning: variable length array 'mags' is used [-Wvla]
  629 |                 Pair mags[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:634:22: warning: variable length array 'sums' is used [-Wvla]
  634 |                 TYPE sums[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:648:22: warning: variable length array 'signs' is used [-Wvla]
  648 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h: In static member function 'static void ldpctool::SumProductAlgorithm<TYPE, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:693:22: warning: variable length array 'in' is used [-Wvla]
  693 |                 TYPE in[cnt], out[cnt];
      |                      ^~
/build/source/plugins/channelrx/demoddatv/ldpctool/generic.h:693:31: warning: variable length array 'out' is used [-Wvla]
  693 |                 TYPE in[cnt], out[cnt];
      |                               ^~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:63:22: warning: variable length array 'mags' is used [-Wvla]
   63 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:63:33: warning: variable length array 'mins' is used [-Wvla]
   63 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:68:22: warning: variable length array 'signs' is used [-Wvla]
   68 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumAlgorithm<ldpctool::SIMD<signed char, WIDTH>, UPDATE>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:127:22: warning: variable length array 'mags' is used [-Wvla]
  127 |                 TYPE mags[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:191:22: warning: variable length array 'mags' is used [-Wvla]
  191 |                 TYPE mags[cnt], mins[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:191:33: warning: variable length array 'mins' is used [-Wvla]
  191 |                 TYPE mags[cnt], mins[cnt];
      |                                 ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:196:22: warning: variable length array 'signs' is used [-Wvla]
  196 |                 TYPE signs[cnt];
      |                      ^~~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::OffsetMinSumAlgorithm<ldpctool::SIMD<signed char, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:256:22: warning: variable length array 'mags' is used [-Wvla]
  256 |                 TYPE mags[cnt];
      |                      ^~~~
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h: In static member function 'static void ldpctool::MinSumCAlgorithm<ldpctool::SIMD<TYPE, WIDTH>, UPDATE, FACTOR>::finalp(TYPE*, int)':
/build/source/plugins/channelrx/demoddatv/ldpctool/algorithms.h:336:22: warning: variable length array 'tmp' is used [-Wvla]
  336 |                 TYPE tmp[cnt];
      |                      ^~~
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h: In member function 'void leansdr::s2_frame_receiver<T, SOFTSYMB>::run_frame_probe_locked()':
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:905:29: warning: variable length array 'plh_symbols' is used [-Wvla]
  905 |         std::complex<float> plh_symbols[PLH_LENGTH];
      |                             ^~~~~~~~~~~
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:1003:29: warning: variable length array 'plh_expected' is used [-Wvla]
 1003 |         std::complex<float> plh_expected[PLH_LENGTH];
      |                             ^~~~~~~~~~~~
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h: In member function 'float leansdr::s2_frame_receiver<T, SOFTSYMB>::find_plheader(sampler_state*, int)':
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:1446:29: warning: variable length array 'symbs' is used [-Wvla]
 1446 |             std::complex<T> symbs[sof.LENGTH];
      |                             ^~~~~
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h: In member function 'float leansdr::s2_frame_receiver<T, SOFTSYMB>::interp_match_pilot(sampler_state*)':
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:1587:25: warning: variable length array 'symbols' is used [-Wvla]
 1587 |         std::complex<T> symbols[pilot.LENGTH];
      |                         ^~~~~~~
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:1588:25: warning: variable length array 'expected' is used [-Wvla]
 1588 |         std::complex<T> expected[pilot.LENGTH];
      |                         ^~~~~~~~
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h: In member function 'float leansdr::s2_frame_receiver<T, SOFTSYMB>::interp_match_sof(sampler_state*)':
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:1606:25: warning: variable length array 'symbols' is used [-Wvla]
 1606 |         std::complex<T> symbols[pilot.LENGTH];
      |                         ^~~~~~~
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp: In member function 'void DATVDemodSink::InitDATVS2Framework()':
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:1099:10: warning: variable 'commandFileValid' set but not used [-Wunused-but-set-variable]
 1099 |     bool commandFileValid = false;
      |          ^~~~~~~~~~~~~~~~
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp: In member function 'virtual void DATVDemodSink::feed(const std::vector<Sample>::const_iterator&, const std::vector<Sample>::const_iterator&)':
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:1198:11: warning: unused variable 'fltI' [-Wunused-variable]
 1198 |     float fltI;
      |           ^~~~
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:1199:11: warning: unused variable 'fltQ' [-Wunused-variable]
 1199 |     float fltQ;
      |           ^~~~
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:1200:21: warning: unused variable 'objRF' [-Wunused-variable]
 1200 |     fftfilt::cmplx *objRF;
      |                     ^~~~~
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:1201:9: warning: unused variable 'intRFOut' [-Wunused-variable]
 1201 |     int intRFOut;
      |         ^~~~~~~~
/build/source/plugins/channelrx/demoddatv/datvdemodsink.cpp:1202:9: warning: unused variable 'lngWritable' [-Wunused-variable]
 1202 |     int lngWritable=0;
      |         ^~~~~~~~~~~
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h: In instantiation of 'void leansdr::s2_fecdec_helper<SOFTBIT, SOFTBYTE>::receive_frame(const helper_job*) [with SOFTBIT = signed char; SOFTBYTE = leansdr::llr_sb]':
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:3698:17:   required from 'void leansdr::s2_fecdec_helper<SOFTBIT, SOFTBYTE>::run() [with SOFTBIT = signed char; SOFTBYTE = leansdr::llr_sb]'
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:3671:10:   required from here
/build/source/plugins/channelrx/demoddatv/leansdr/dvbs2.h:3838:13: warning: unused variable 'iosize' [-Wunused-variable]
 3838 |         int iosize = (pls->framebits() / 8) * sizeof(ldpc_buf[0]);
      |             ^~~~~~
At top level:
cc1plus: note: unrecognized command-line option '-Wno-inconsistent-missing-override' may have been intended to silence earlier diagnostics
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/j9sb0jl1sak696ny9zk5qw153mqppl1i-sdrangel-7.22.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/a92vwidym12jmp1ngd9vs3g3syz3p2nw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jzg9zjdr6nx4b13a2jmd23cignyx8m2y-nixos-system-Bitscoper-WorkStation-24.11pre692963.a3c0b3b21515.drv' failed to build
```
### Additional context

Occurs when doing `sudo nixos-rebuild switch --upgrade-all` on NixOS unstable.

### Notify maintainers

@alkeryn @Tungsten842

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11pre690827.5633bcff0c61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349450
