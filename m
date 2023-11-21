From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.imageio: 2.32.0 -> 2.33.0
Date: Tue, 21 Nov 2023 13:43:11 +0000
Message-ID: <268651.c1820951401@nixpkgs.nixlore.dev>
In-Reply-To: <268651@nixpkgs.nixlore.dev>
References: <268651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268651#issuecomment-1820951401
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I must admit that I have no clue on how to fix that...
```
tests/test_deprecation.py ..                                             [ 32%]
tests/test_dictionary.py .                                               [ 32%]
tests/test_encode.py ..Fatal Python error: Segmentation fault

Current thread 0x00000001e2a46080 (most recent call first):
  File "/private/tmp/nix-build-python3.11-av-10.0.0.drv-0/source/tests/test_encode.py", line 164 in test_encoding_with_pts
  File "/nix/store/ai4hd8f1xhr0rfjdr17bxx1rwi42sx97-python3-3.11.6/lib/python3.11/unittest/case.py", line 579 in _callTestMethod
  File "/nix/store/ai4hd8f1xhr0rfjdr17bxx1rwi42sx97-python3-3.11.6/lib/python3.11/unittest/case.py", line 623 in run
  File "/nix/store/ai4hd8f1xhr0rfjdr17bxx1rwi42sx97-python3-3.11.6/lib/python3.11/unittest/case.py", line 678 in __call__
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/unittest.py", line 333 in runtest
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 169 in pytest_runtest_call
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 262 in <lambda>
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 261 in call_runtest_hook
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 222 in call_and_report
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 133 in runtestprotocol
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 114 in pytest_runtest_protocol
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 350 in pytest_runtestloop
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 325 in _main
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 271 in wrap_session
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 318 in pytest_cmdline_main
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/7jjjp2m5v063cpccn2imn3kx6k8y74nx-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/config/__init__.py", line 169 in main
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/config/__init__.py", line 192 in console_main
  File "/nix/store/y6xaw9jxm878fb2x68z1j0m0p9qkx40k-python3.11-pytest-7.4.3/lib/python3.11/site-packages/pytest/__main__.py", line 5 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: av._core, av.logging, av.bytesource, av.buffer, av.audio.format, av.enum, av.error, av.utils, av.option, av.descriptor, av.container.pyio, av.dictionary, av.format, av.stream, av.container.streams, av.sidedata.motionvectors, av.sidedata.sidedata, av.packet, av.container.input, av.container.output, av.container.core, av.codec.context, av.video.format, av.video.reformatter, av.plane, av.video.plane, av.video.frame, av.video.stream, av.codec.codec, av.frame, av.audio.layout, av.audio.plane, av.audio.frame, av.audio.stream, av.audio.fifo, av.filter.pad, av.filter.link, av.filter.context, av.filter.graph, av.filter.filter, av.audio.resampler, PIL._imaging, numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, av.subtitles.subtitle, av.video.codeccontext, av.audio.codeccontext (total: 58)
/nix/store/2pqqdn2grr44ch4337jaqrwlzc7myv8m-pytest-check-hook/nix-support/setup-hook: line 53: 62860 Segmentation fault: 11  /nix/store/ai4hd8f1xhr0rfjdr17bxx1rwi42sx97-python3-3.11.6/bin/python3.11 -m pytest -k "not test_writing_to_custom_io" --ignore="tests/test_doctests.py" --ignore="tests/test_timeout.py" --deselect=tests/test_audiofifo.py::TestAudioFifo::test_data --deselect=tests/test_codec_context.py::TestCodecContext::test_codec_tag --deselect=tests/test_codec_context.py::TestCodecContext::test_parse --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_aac --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_dnxhd --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_dvvideo --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_h264 --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_mjpeg --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_mp2 --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_mpeg1video --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_mpeg4 --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_pcm_s24le --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_png --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_tiff --deselect=tests/test_codec_context.py::TestEncoding::test_encoding_xvid --deselect=tests/test_decode.py::TestDecode::test_decode_audio_sample_count --deselect=tests/test_decode.py::TestDecode::test_decoded_motion_vectors --deselect=tests/test_decode.py::TestDecode::test_decoded_motion_vectors_no_flag --deselect=tests/test_decode.py::TestDecode::test_decoded_time_base --deselect=tests/test_decode.py::TestDecode::test_decoded_video_frame_count --deselect=tests/test_encode.py::TestBasicAudioEncoding::test_transcode --deselect=tests/test_file_probing.py::TestAudioProbe::test_container_probing --deselect=tests/test_file_probing.py::TestAudioProbe::test_stream_probing --deselect=tests/test_file_probing.py::TestDataProbe::test_container_probing --deselect=tests/test_file_probing.py::TestDataProbe::test_stream_probing --deselect=tests/test_file_probing.py::TestSubtitleProbe::test_container_probing --deselect=tests/test_file_probing.py::TestSubtitleProbe::test_stream_probing --deselect=tests/test_file_probing.py::TestVideoProbe::test_container_probing --deselect=tests/test_file_probing.py::TestVideoProbe::test_stream_probing --deselect=tests/test_python_io.py::TestPythonIO::test_reading_from_buffer --deselect=tests/test_python_io.py::TestPythonIO::test_reading_from_buffer_no_see --deselect=tests/test_python_io.py::TestPythonIO::test_reading_from_file --deselect=tests/test_python_io.py::TestPythonIO::test_reading_from_pipe_readonly --deselect=tests/test_python_io.py::TestPythonIO::test_reading_from_write_readonl --deselect=tests/test_seek.py::TestSeek::test_decode_half --deselect=tests/test_seek.py::TestSeek::test_seek_end --deselect=tests/test_seek.py::TestSeek::test_seek_float --deselect=tests/test_seek.py::TestSeek::test_seek_int64 --deselect=tests/test_seek.py::TestSeek::test_seek_middle --deselect=tests/test_seek.py::TestSeek::test_seek_start --deselect=tests/test_seek.py::TestSeek::test_stream_seek --deselect=tests/test_streams.py::TestStreams::test_selection --deselect=tests/test_streams.py::TestStreams::test_stream_tuples --deselect=tests/test_subtitles.py::TestSubtitle::test_movtext --deselect=tests/test_subtitles.py::TestSubtitle::test_vobsub --deselect=tests/test_videoframe.py::TestVideoFrameImage::test_roundtrip
/nix/store/2a1pjx5crgygz7wbvl1lmp49n6apfp8r-stdenv-darwin/setup: line 1568: pop_var_context: head of shell_variables not a function context
```
