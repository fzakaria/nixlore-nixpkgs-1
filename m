From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] recoll: 1.39.1 -> 1.43.2
Date: Fri, 27 Jun 2025 19:28:52 +0000
Message-ID: <418294.c3014166092@nixpkgs.nixlore.dev>
In-Reply-To: <418294@nixpkgs.nixlore.dev>
References: <418294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418294#issuecomment-3014166092
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418294`
Commit: `a426673dcdfcb0b71057b4f1e640534573b4044e`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox

---

Error logs: `x86_64-darwin`

recoll
<pre>C compiler for the host machine: clang (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 19.1.7 "clang version 19.1.7")
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/6a30pxqzr3hxspghxkx76r5i35dn8vw4-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.13.8
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.46
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency "x11" not found, tried pkgconfig and framework

A full log can be found at /private/tmp/nix-build-recoll-1.43.2.drv-5/recoll-1.43.2/build/meson-logs/meson-log.txt</pre>

python313Packages.recoll
<pre>C compiler for the host machine: clang (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 19.1.7 "clang version 19.1.7")
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/6a30pxqzr3hxspghxkx76r5i35dn8vw4-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.13.8
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.46
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency "x11" not found, tried pkgconfig and framework

A full log can be found at /private/tmp/nix-build-recoll-1.43.2.drv-3/recoll-1.43.2/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[98/130] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[99/130] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[100/130] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[101/130] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[102/130] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[103/130] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[104/130] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[105/130] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[106/130] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[107/130] Linking target librecoll.39.dylib
FAILED: librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/7z30a7rz46rr0qv6c9zva5kh7i9s271n-xapian-1.4.27/lib/libxapian.dylib /nix/store/b7xkqcgfnciqcbxshw8dfpbwhdxbhkf4-libxml2-2.13.8/lib/libxml2.dylib /nix/store/jx9yas2gkvf5bn0fcgbxbb5zbklndi78-libxslt-1.1.43/lib/libxslt.dylib /nix/store/qyka6wd4i9pl3qim7qkllkcj32wkd0zx-zlib-1.3.1/lib/libz.dylib /nix/store/azx4xvyp8xb3dxpdq1jv57lrr29hdm6h-file-5.46/lib/libmagic.dylib -liconv -F/nix/store/y9akl0p7267f7mfkhx5y1l4j47cwff76-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture x86_64:
  "_IOPSCopyPowerSourcesInfo", referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  "_IOPSGetProvidingPowerSourceType", referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-darwin`

recoll
<pre>C compiler for the host machine: clang (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 19.1.7 "clang version 19.1.7")
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/svafyjg9cly5zrq6hvbd34d14szvx2l7-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.13.8
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.46
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency "x11" not found, tried pkgconfig and framework

A full log can be found at /private/tmp/nix-build-recoll-1.43.2.drv-0/recoll-1.43.2/build/meson-logs/meson-log.txt</pre>

python313Packages.recoll
<pre>C compiler for the host machine: clang (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 19.1.7 "clang version 19.1.7")
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/svafyjg9cly5zrq6hvbd34d14szvx2l7-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.13.8
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.46
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency "x11" not found, tried pkgconfig and framework

A full log can be found at /private/tmp/nix-build-recoll-1.43.2.drv-2/recoll-1.43.2/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[98/130] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[99/130] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[100/130] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[101/130] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[102/130] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[103/130] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[104/130] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[105/130] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[106/130] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[107/130] Linking target librecoll.39.dylib
FAILED: librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/ia0mdg8mymz1953vbwq313vq8s1azh7a-xapian-1.4.27/lib/libxapian.dylib /nix/store/fy1l8akbxlmi6z7k92aiyqnxf81xwf9h-libxml2-2.13.8/lib/libxml2.dylib /nix/store/jv4jq19r75yf624adfygrh9zk8z03c8k-libxslt-1.1.43/lib/libxslt.dylib /nix/store/nvss2yn25aqrsri04bxj6izw2gwb65fy-zlib-1.3.1/lib/libz.dylib /nix/store/bpibjj5f5z5p73afivj0ljzbpdgnjbi0-file-5.46/lib/libmagic.dylib -liconv -F/nix/store/w41ks2baj649algkjnbh9746cprrnr1k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture arm64:
  "_IOPSCopyPowerSourcesInfo", referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  "_IOPSGetProvidingPowerSourceType", referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>
