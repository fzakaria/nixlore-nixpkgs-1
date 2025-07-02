From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils-unwrapped-all-targets: fix build on Darwin
Date: Wed, 02 Jul 2025 21:34:28 +0000
Message-ID: <421722.c3029387119@nixpkgs.nixlore.dev>
In-Reply-To: <421722@nixpkgs.nixlore.dev>
References: <421722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421722#issuecomment-3029387119
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421722`
Commit: `b57b6a4782ab8664f167b067e3ad2e6937f2ca26`

---
### `aarch64-darwin`

  :x: 38 packages failed to build:

- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- gtkgnutella
- libbfd
- libopcodes
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  :white_check_mark: 10 packages built:

- binutils-unwrapped-all-targets
- binutils-unwrapped-all-targets.dev
- binutils-unwrapped-all-targets.info
- binutils-unwrapped-all-targets.lib
- binutils-unwrapped-all-targets.man
- cargo-bolero
- diffoscope
- diffoscope.dist
- diffoscope.man
- vengi-tools

---

Error logs: `aarch64-darwin`

diffoscopeMinimal
<pre>tests/comparators/test_ps.py::test_internal_diff SKIPPED (requires
ps2ascii)                                                                [ 42%]
tests/comparators/test_ps.py::test_text_diff SKIPPED (requires ps2ascii) [ 42%]
tests/comparators/test_ps.py::test_compare_non_existing SKIPPED          [ 43%]
tests/comparators/test_python.py::test_identification PASSED             [ 43%]
tests/comparators/test_python.py::test_no_differences PASSED             [ 43%]
tests/comparators/test_python.py::test_diff PASSED                       [ 43%]
tests/comparators/test_python.py::test_compare_non_existing PASSED       [ 43%]
tests/comparators/test_rdata.py::test_identification PASSED              [ 43%]
tests/comparators/test_rdata.py::test_no_differences PASSED              [ 43%]
tests/comparators/test_rdata.py::test_num_items_rdb SKIPPED (requires
Rscript)                                                                 [ 43%]
tests/comparators/test_rdata.py::test_num_items_rdx SKIPPED (requires
Rscript)                                                                 [ 44%]
tests/comparators/test_rdata.py::test_item_rdx SKIPPED (requires
Rscript)                                                                 [ 44%]
tests/comparators/test_rlib.py::test_identification PASSED               [ 44%]
tests/comparators/test_rlib.py::test_no_differences PASSED               [ 44%]
tests/comparators/test_rlib.py::test_num_items PASSED                    [ 44%]
tests/comparators/test_rlib.py::test_item0_armap Terminated: 15</pre>

gtkgnutella
<pre>1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
3 warnings generated.
6 warnings generated.
1 warning generated.
1 warning generated.
267 warnings generated.
/nix/store/bcdc67d3d3jkbl35ccxmvyan5kmic9lc-coreutils-9.7/bin/rm -f libshared.a
ar rc libshared.a adns.o aging.o aje.o alloca.o aq.o arc4random.o argv.o ascii.o atio.o atoms.o balloc.o barrier.o base16.o base32.o base64.o bfd_util.o bg.o bigint.o bit_array.o bit_field.o bsearch.o bstr.o buf.o chi2.o ckalloc.o cmwc.o cobs.o compat_gettid.o compat_misc.o compat_pause.o compat_pio.o compat_poll.o compat_sendfile.o compat_setjmp.o compat_sleep_ms.o compat_statvfs.o compat_un.o compat_usleep.o concat.o cond.o constants.o cpufreq.o cq.o crash.o crc.o cstr.o dam.o dbmap.o dbmw.o dbstore.o dbus_util.o debug.o dl_util.o dualhash.o elist.o entropy.o erbtree.o eslist.o etree.o eval.o event.o evq.o exit.o exit2str.o fast_assert.o fd.o file.o file_object.o filehead.o filelock.o filename.o float.o fragcheck.o frand.o fs_free_space.o ftw.o gen-iprange.o gentime.o getcpucount.o getdate.o getgateway.o gethomedir.o getline.o getphysmemsize.o glib-missing.o glog.o gnet_host.o halloc.o hash.o hashing.o hashlist.o hashtable.o header.o hevset.o hikset.o host_addr.o hset.o hstrfn.o htable.o html.o http_range.o idtable.o inputevt.o iovec.o iprange.o ipset.o iso3166.o launch.o leak.o list.o listener.o log.o magnet.o malloc.o map.o mem.o mempcpy.o memusage.o mime_type.o mingw32.o misc.o mtwist.o mutex.o nid.o nv.o offtime.o ohash_table.o omalloc.o once.o options.o ostream.o pagetable.o palloc.o parse.o path.o patricia.o pattern.o plist.o pmsg.o pow2.o product.o progname.o prop.o pslist.o qlock.o rand31.o random.o rbtree.o regex.o ripening.o rwlock.o sectoken.o semaphore.o sequence.o setproctitle.o sha1.o shuffle.o signal.o slist.o smsort.o sorted_array.o spinlock.o spopen.o stacktrace.o stats.o str.o stringify.o strpcpy.o strtok.o strvec.o symbols.o symtab.o tea.o teq.o thread.o tiger.o tigertree.o timestamp.o tm.o tmalloc.o tokenizer.o tqsort.o tsig.o url.o urn.o utf8.o vector.o vendors.o vmea.o vmm.o vsort.o waiter.o walloc.o watcher.o wd.o well.o win32dlp.o wordvec.o wq.o xmalloc.o xslist.o xsort.o xsort_data.o xxtea.o zalloc.o zlib_util.o
/usr/bin/ranlib libshared.a
make[3]: Leaving directory '/private/tmp/nix-build-gtk-gnutella-1.2.2.drv-0/source/src/lib'
Continuing in src...
make[2]: Leaving directory '/private/tmp/nix-build-gtk-gnutella-1.2.2.drv-0/source/src'
make[1]: *** [Makefile:108: subdirs] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gtk-gnutella-1.2.2.drv-0/source'
make: *** [Makefile:186: all] Error 2</pre>
