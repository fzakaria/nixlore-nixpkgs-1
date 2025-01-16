From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: fix cross-compilation
Date: Thu, 16 Jan 2025 00:12:59 +0000
Message-ID: <374150.c2594189453@nixpkgs.nixlore.dev>
In-Reply-To: <374150@nixpkgs.nixlore.dev>
References: <374150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374150#issuecomment-2594189453
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot to swtich the branch. But there are also errors.

log
> -- Build files have been written to: /build/source/native-build
       > [  1%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_core.cpp.o
       > [  2%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_file_utils.cpp.o
       > [  2%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_generate.cpp.o
       > [  3%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_writer.cpp.o
       > [  4%] Building C object td/generate/tl-parser/CMakeFiles/tl-parser.dir/crc32.c.o
       > [  5%] Building C object td/generate/tl-parser/CMakeFiles/tl-parser.dir/tlc.c.o
       > [  6%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_string_outputer.cpp.o
       > [  7%] Building C object td/generate/tl-parser/CMakeFiles/tl-parser.dir/tl-parser.c.o
       > [  8%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_file_outputer.cpp.o
       > [  9%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_outputer.cpp.o
       > [ 10%] Building CXX object tdtl/CMakeFiles/tdtl.dir/td/tl/tl_config.cpp.o
       > [ 11%] Building CXX object tdutils/generate/CMakeFiles/generate_mime_types_gperf.dir/generate_mime_types_gperf.cpp.o
       > [ 12%] Linking CXX executable generate_mime_types_gperf
       > [ 12%] Built target generate_mime_types_gperf
       > [ 13%] Generating /build/source/tdutils/generate/auto/mime_type_to_extension.gperf, /build/source/tdutils/generate/auto/extension_to_mime_type.gperf
       > /build/source/native-build/tdutils/generate/generate_mime_types_gperf: line 2: syntax error: unterminated quoted string
       > make[2]: *** [tdutils/generate/CMakeFiles/tdmime_auto.dir/build.make:83: /build/source/tdutils/generate/auto/mime_type_to_extension.gperf] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:1025: tdutils/generate/CMakeFiles/tdmime_auto.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 14%] Linking C executable tl-parser
       > [ 15%] Linking CXX static library libtdtl.a
       > [ 15%] Built target tdtl
       > [ 15%] Built target tl-parser
       > make: *** [Makefile:146: all] Error 2
