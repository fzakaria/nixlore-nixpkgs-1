From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues with `cinny` and `cinny-desktop`
Date: Mon, 16 Sep 2024 20:36:15 +0000
Message-ID: <283756.c2353970050@nixpkgs.nixlore.dev>
In-Reply-To: <283756@nixpkgs.nixlore.dev>
References: <283756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283756#issuecomment-2353970050
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change with that one, either.

I do realize now that Webkit coredumps when I run Cinny.

Logs
```
Sep 16 13:32:13 austin-desktop systemd-coredump[147230]: Process 147142 (WebKitWebProces) of user 1000 terminated abnormally with signal 6/ABRT, processing...
Sep 16 13:32:23 austin-desktop systemd-coredump[147231]: Process 147142 (WebKitWebProces) of user 1000 dumped core.
                                                         
                                                         Module libGLESv2.so.2 without build-id.
                                                         Module libxshmfence.so.1 without build-id.
                                                         Module libxcb-sync.so.1 without build-id.
                                                         Module libxcb-present.so.0 without build-id.
                                                         Module libxcb-xfixes.so.0 without build-id.
                                                         Module libxcb-dri2.so.0 without build-id.
                                                         Module libdconfsettings.so without build-id.
                                                         Module libpciaccess.so.0 without build-id.
                                                         Module libncursesw.so.6 without build-id.
                                                         Module libdrm_intel.so.1 without build-id.
                                                         Module libdrm_amdgpu.so.1 without build-id.
                                                         Module libdrm_radeon.so.1 without build-id.
                                                         Module libsensors.so.5 without build-id.
                                                         Module libxcb-dri3.so.0 without build-id.
                                                         Module libidn2.so.0 without build-id.
                                                         Module libunistring.so.5 without build-id.
                                                         Module libvmaf.so.3 without build-id.
                                                         Module libGLdispatch.so.0 without build-id.
                                                         Module libzstd.so.1 without build-id.
                                                         Module liblzma.so.5 without build-id.
                                                         Module libXdmcp.so.6 without build-id.
                                                         Module libXau.so.6 without build-id.
                                                         Module libdatrie.so.1 without build-id.
                                                         Module libjson-glib-1.0.so.0 without build-id.
                                                         Module libxcb-randr.so.0 without build-id.
                                                         Module libgudev-1.0.so.0 without build-id.
                                                         Module libevdev.so.2 without build-id.
                                                         Module libaspell.so.15 without build-id.
                                                         Module libpsl.so.5 without build-id.
                                                         Module libaom.so.3 without build-id.
                                                         Module libdav1d.so.7 without build-id.
                                                         Module libyuv.so without build-id.
                                                         Module libbrotlienc.so.1 without build-id.
                                                         Module libbrotlicommon.so.1 without build-id.
                                                         Module libjxl_cms.so.0.10 without build-id.
                                                         Module libsharpyuv.so.0 without build-id.
                                                         Module libX11-xcb.so.1 without build-id.
                                                         Module libGLX.so.0 without build-id.
                                                         Module libEGL.so.1 without build-id.
                                                         Module liborc-0.4.so.0 without build-id.
                                                         Module libunwind.so.8 without build-id.
                                                         Module libexpat.so.1 without build-id.
                                                         Module libbz2.so.1 without build-id.
                                                         Module libbrotlidec.so.1 without build-id.
                                                         Module libwoff2common.so.1.0.2 without build-id.
                                                         Module libcap.so.2 without build-id.
                                                         Module libpcre2-8.so.0 without build-id.
                                                         Module libffi.so.8 without build-id.
                                                         Module libselinux.so.1 without build-id.
                                                         Module libxcb-shm.so.0 without build-id.
                                                         Module libxcb-render.so.0 without build-id.
                                                         Module libxcb.so.1 without build-id.
                                                         Module libXrender.so.1 without build-id.
                                                         Module libgraphite2.so.3 without build-id.
                                                         Module libthai.so.0 without build-id.
                                                         Module libXinerama.so.1 without build-id.
                                                         Module libXrandr.so.2 without build-id.
                                                         Module libXcomposite.so.1 without build-id.
                                                         Module libXdamage.so.1 without build-id.
                                                         Module libXcursor.so.1 without build-id.
                                                         Module libXext.so.6 without build-id.
                                                         Module libxkbcommon.so.0 without build-id.
                                                         Module libXfixes.so.3 without build-id.
                                                         Module libtracker-sparql-3.0.so.0 without build-id.
                                                         Module libXi.so.6 without build-id.
                                                         Module libfribidi.so.0 without build-id.
                                                         Module libpangoft2-1.0.so.0 without build-id.
                                                         Module libdrm.so.2 without build-id.
                                                         Module libseccomp.so.2 without build-id.
                                                         Module libmanette-0.2.so.0 without build-id.
                                                         Module libX11.so.6 without build-id.
                                                         Module libtasn1.so.6 without build-id.
                                                         Module libenchant-2.so.2 without build-id.
                                                         Module libavif.so.16 without build-id.
                                                         Module libjxl.so.0.10 without build-id.
                                                         Module libwebp.so.7 without build-id.
                                                         Module libwebpdemux.so.2 without build-id.
                                                         Module libpng16.so.16 without build-id.
                                                         Module libjpeg.so.62 without build-id.
                                                         Module libgsttranscoder-1.0.so.0 without build-id.
                                                         Module libgpg-error.so.0 without build-id.
                                                         Module libgcrypt.so.20 without build-id.
                                                         Module libharfbuzz-icu.so.0 without build-id.
                                                         Module libfreetype.so.6 without build-id.
                                                         Module libfontconfig.so.1 without build-id.
                                                         Module libwoff2dec.so.1.0.2 without build-id.
                                                         Module liblcms2.so.2 without build-id.
                                                         Module libxslt.so.1 without build-id.
                                                         Module libxml2.so.2 without build-id.
                                                         Module libepoxy.so.0 without build-id.
                                                         Module libgcc_s.so.1 without build-id.
                                                         Module libstdc++.so.6 without build-id.
                                                         Module libbacktrace.so.0 without build-id.
                                                         Module libatomic.so.1 without build-id.
                                                         Module libicuuc.so.74 without build-id.
                                                         Module libicui18n.so.74 without build-id.
                                                         Module libicudata.so.74 without build-id.
                                                         Module libharfbuzz.so.0 without build-id.
                                                         Module libpango-1.0.so.0 without build-id.
                                                         Module libpangocairo-1.0.so.0 without build-id.
                                                         Module libz.so.1 without build-id.
                                                         Stack trace of thread 147215:
                                                         #0  0x00007f60681b57dc __pthread_kill_implementation (libc.so.6 + 0x927dc)
                                                         element-hq/element-desktop#1  0x00007f6068163516 raise (libc.so.6 + 0x40516)
                                                         element-hq/element-desktop#2  0x00007f606814b935 abort (libc.so.6 + 0x28935)
                                                         element-hq/element-desktop#3  0x00007f606b1992e2 _ZNK3JSC4Wasm10BBQJITImpl6BBQJIT8Location9asAddressEv.cold (libjavascriptcoregtk-4.0.so.18 + 0x1992e2)
                                                         element-hq/element-desktop#4  0x00007f606c61ffe7 _ZN3JSC4Wasm10BBQJITImpl6BBQJIT14emitMoveMemoryENS0_8TypeKindENS2_8LocationES4_ (libjavascriptcoregtk-4.0.so.18 + 0x161ffe7)
                                                         element-hq/element-desktop#5  0x00007f606c5d4b9b _ZN3JSC4Wasm10BBQJITImpl6BBQJIT20returnValuesFromCallILm8EEEvRN3WTF6VectorINS2_5ValueEXT_ENS4_15CrashOnOverflowELm16ENS4_10FastMallocEEERKNS0_17FunctionSignatureERKNS0_15CallInformationE (libjavascriptcoregtk-4.0.so.18 + 0x15d4b9b)
                                                         element-hq/element-desktop#6  0x00007f606c5c0c7f _ZN3JSC4Wasm10BBQJITImpl6BBQJIT7addCallEjRKNS0_14TypeDefinitionERN3WTF6VectorINS2_5ValueELm0ENS6_15CrashOnOverflowELm16ENS6_10FastMallocEEERNS7_IS8_Lm8ES9_Lm16ESA_EENS_16CallLinkInfoBase8CallTypeE (libjavascriptcoregtk-4.0.so.18 + 0x15c0c7f)
                                                         element-hq/element-desktop#7  0x00007f606c60c0e5 _ZN3JSC4Wasm14FunctionParserINS0_10BBQJITImpl6BBQJITEE15parseExpressionEv (libjavascriptcoregtk-4.0.so.18 + 0x160c0e5)
                                                         element-hq/element-desktop#8  0x00007f606c61c8d5 _ZN3JSC4Wasm14FunctionParserINS0_10BBQJITImpl6BBQJITEE9parseBodyEv (libjavascriptcoregtk-4.0.so.18 + 0x161c8d5)
                                                         element-hq/element-desktop#9  0x00007f606c61d1c2 _ZN3JSC4Wasm14FunctionParserINS0_10BBQJITImpl6BBQJITEE5parseEv (libjavascriptcoregtk-4.0.so.18 + 0x161d1c2)
                                                         element-hq/element-desktop#10 0x00007f606c5c325d _ZN3JSC4Wasm18parseAndCompileBBQERNS0_18CompilationContextERNS0_9BBQCalleeERKNS0_12FunctionDataERKNS0_14TypeDefinitionERN3WTF6VectorINS0_22UnlinkedWasmToWasmCallELm0ENSB_15CrashOnOverflowELm16ENSB_10FastMallocEEERKNS0_17ModuleInformationENS_10MemoryModeEjSt8optionalIbEjPNS0_11TierUpCountE (libjavascriptcoregtk-4.0.so.18 + 0x15c325d)
                                                         element-hq/element-desktop#11 0x00007f606c66f9b9 _ZN3JSC4Wasm7BBQPlan15compileFunctionEjRNS0_9BBQCalleeERNS0_18CompilationContextERN3WTF6VectorINS0_22UnlinkedWasmToWasmCallELm0ENS6_15CrashOnOverflowELm16ENS6_10FastMallocEEEPNS0_11TierUpCountE (libjavascriptcoregtk-4.0.so.18 + 0x166f9b9)
                                                         element-hq/element-desktop#12 0x00007f606c688313 _ZN3JSC4Wasm7BBQPlan4workENS0_4Plan17CompilationEffortE (libjavascriptcoregtk-4.0.so.18 + 0x1688313)
                                                         element-hq/element-desktop#13 0x00007f606c86afcb _ZN3JSC4Wasm8Worklist6Thread4workEv (libjavascriptcoregtk-4.0.so.18 + 0x186afcb)
                                                         element-hq/element-desktop#14 0x00007f606c956207 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956207)
                                                         element-hq/element-desktop#15 0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#16 0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#17 0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#18 0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147144:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d118ec g_main_context_iteration (libglib-2.0.so.0 + 0x618ec)
                                                         element-hq/element-desktop#3  0x00007f6068d11941 glib_worker_main (libglib-2.0.so.0 + 0x61941)
                                                         element-hq/element-desktop#4  0x00007f6068d400ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147147:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d118ec g_main_context_iteration (libglib-2.0.so.0 + 0x618ec)
                                                         element-hq/element-desktop#3  0x00007f6059de3d9d dconf_gdbus_worker_thread (libdconfsettings.so + 0xcd9d)
                                                         element-hq/element-desktop#4  0x00007f6068d400ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147145:
                                                         #0  0x00007f6068230ded syscall (libc.so.6 + 0x10dded)
                                                         element-hq/element-desktop#1  0x00007f6068d6f640 g_cond_wait_until (libglib-2.0.so.0 + 0xbf640)
                                                         element-hq/element-desktop#2  0x00007f6068cd862b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2862b)
                                                         element-hq/element-desktop#3  0x00007f6068cd8ca1 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x28ca1)
                                                         element-hq/element-desktop#4  0x00007f6068d40a65 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x90a65)
                                                         element-hq/element-desktop#5  0x00007f6068d400ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147146:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f60689358e6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1328e6)
                                                         element-hq/element-desktop#4  0x00007f6068d400ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147177:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#4  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#5  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147173:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147167:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147216:
                                                         #0  0x00007f60681b570f __pthread_kill_implementation (libc.so.6 + 0x9270f)
                                                         element-hq/element-desktop#1  0x00007f606ca0607d _ZN3WTF6Thread7suspendERKNS_19ThreadSuspendLockerE (libjavascriptcoregtk-4.0.so.18 + 0x1a0607d)
                                                         element-hq/element-desktop#2  0x00007f606c991746 _ZN3WTF17sendMessageScopedERKNS_19ThreadSuspendLockerERNS_6ThreadERKNS_12ScopedLambdaIFvRNS_17PlatformRegistersEEEE (libjavascriptcoregtk-4.0.so.18 + 0x1991746)
                                                         element-hq/element-desktop#3  0x00007f606c77672e _ZN3JSC4Wasm33resetInstructionCacheOnAllThreadsEv (libjavascriptcoregtk-4.0.so.18 + 0x177672e)
                                                         element-hq/element-desktop#4  0x00007f606c6d1d1e _ZN3JSC4Wasm18CallsiteCollection23updateCallsitesToCallUsERKN3WTF14AbstractLockerERNS0_11CalleeGroupENS_17CodeLocationLabelILNS2_6PtrTagE64376EEEjj (libjavascriptcoregtk-4.0.so.18 + 0x16d1d1e)
                                                         element-hq/element-desktop#5  0x00007f606c688a60 _ZN3JSC4Wasm7BBQPlan4workENS0_4Plan17CompilationEffortE (libjavascriptcoregtk-4.0.so.18 + 0x1688a60)
                                                         element-hq/element-desktop#6  0x00007f606c86afcb _ZN3JSC4Wasm8Worklist6Thread4workEv (libjavascriptcoregtk-4.0.so.18 + 0x186afcb)
                                                         element-hq/element-desktop#7  0x00007f606c956207 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956207)
                                                         element-hq/element-desktop#8  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#9  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#10 0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#11 0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147204:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147152:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#4  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#5  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147150:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#4  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#5  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147164:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147143:
                                                         #0  0x00007f6068230ded syscall (libc.so.6 + 0x10dded)
                                                         element-hq/element-desktop#1  0x00007f6068d6f450 g_cond_wait (libglib-2.0.so.0 + 0xbf450)
                                                         element-hq/element-desktop#2  0x00007f6068cd865b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2865b)
                                                         element-hq/element-desktop#3  0x00007f6068d408a2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x908a2)
                                                         element-hq/element-desktop#4  0x00007f6068d400ad g_thread_proxy (libglib-2.0.so.0 + 0x900ad)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147169:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147223:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147162:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147172:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147211:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147171:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147149:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca5e823 scavenger_thread_main (libjavascriptcoregtk-4.0.so.18 + 0x1a5e823)
                                                         element-hq/element-desktop#3  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#4  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147165:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147217:
                                                         #0  0x00007f606821978b __sched_yield (libc.so.6 + 0xf678b)
                                                         element-hq/element-desktop#1  0x00007f606c97d2d1 _ZN3WTF13LockAlgorithmIhLh1ELh2ENS_14EmptyLockHooksIhEEE8lockSlowERNS_6AtomicIhEE (libjavascriptcoregtk-4.0.so.18 + 0x197d2d1)
                                                         element-hq/element-desktop#2  0x00007f606c68979d _ZN3JSC4Wasm7BBQPlan4workENS0_4Plan17CompilationEffortE (libjavascriptcoregtk-4.0.so.18 + 0x168979d)
                                                         element-hq/element-desktop#3  0x00007f606c86afcb _ZN3JSC4Wasm8Worklist6Thread4workEv (libjavascriptcoregtk-4.0.so.18 + 0x186afcb)
                                                         element-hq/element-desktop#4  0x00007f606c956207 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956207)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147206:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147225:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147205:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147174:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147151:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#4  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#5  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147229:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147185:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#4  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#5  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147221:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147203:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147212:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147163:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147161:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#4  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#5  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147142:
                                                         #0  0x00007f606b1cad21 wasm_load8_u (libjavascriptcoregtk-4.0.so.18 + 0x1cad21)
                                                         element-hq/element-desktop#1  0x00007f606b1c1fdd wasm_trampoline_wasm_call_indirect (libjavascriptcoregtk-4.0.so.18 + 0x1c1fdd)
                                                         element-hq/element-desktop#2  0x00007f606b1c199c wasm_trampoline_wasm_call (libjavascriptcoregtk-4.0.so.18 + 0x1c199c)
                                                         element-hq/element-desktop#3  0x00007f47bfe29bc4 n/a (n/a + 0x0)
                                                         element-hq/element-desktop#4  0x00007f606b1bb1b9 llint_op_call_varargs (libjavascriptcoregtk-4.0.so.18 + 0x1bb1b9)
                                                         element-hq/element-desktop#5  0x00007f606b1ba0e2 llint_op_call (libjavascriptcoregtk-4.0.so.18 + 0x1ba0e2)
                                                         element-hq/element-desktop#6  0x00007f606b1bb1b9 llint_op_call_varargs (libjavascriptcoregtk-4.0.so.18 + 0x1bb1b9)
                                                         element-hq/element-desktop#7  0x00007f606b1bae8e llint_op_call_ignore_result (libjavascriptcoregtk-4.0.so.18 + 0x1bae8e)
                                                         element-hq/element-desktop#8  0x00007f606b1ba0e2 llint_op_call (libjavascriptcoregtk-4.0.so.18 + 0x1ba0e2)
                                                         element-hq/element-desktop#9  0x00007f606b19cebe vmEntryToJavaScript (libjavascriptcoregtk-4.0.so.18 + 0x19cebe)
                                                         element-hq/element-desktop#10 0x00007f606be13335 _ZN3JSC11Interpreter11executeCallEPNS_8JSObjectERKNS_8CallDataENS_7JSValueERKNS_7ArgListE (libjavascriptcoregtk-4.0.so.18 + 0xe13335)
                                                         element-hq/element-desktop#11 0x00007f606c1222d2 _ZN3JSC4callEPNS_14JSGlobalObjectENS_7JSValueERKNS_8CallDataES2_RKNS_7ArgListERN3WTF8NakedPtrINS_9ExceptionEEE (libjavascriptcoregtk-4.0.so.18 + 0x11222d2)
                                                         element-hq/element-desktop#12 0x00007f606fe4e9a7 _ZN7WebCore15JSEventListener11handleEventERNS_22ScriptExecutionContextERNS_5EventE (libwebkit2gtk-4.0.so.37 + 0x224e9a7)
                                                         element-hq/element-desktop#13 0x00007f60702b6372 _ZN7WebCore11EventTarget25innerInvokeEventListenersERNS_5EventEN3WTF6VectorINS3_6RefPtrINS_23RegisteredEventListenerENS3_12RawPtrTraitsIS6_EENS3_21DefaultRefDerefTraitsIS6_EEEELm1ENS3_15CrashOnOverflowELm2ENS3_10FastMallocEEENS0_16EventInvokePhaseE (libwebkit2gtk-4.0.so.37 + 0x26b6372)
                                                         element-hq/element-desktop#14 0x00007f60702b6a62 _ZN7WebCore11EventTarget18fireEventListenersERNS_5EventENS0_16EventInvokePhaseE (libwebkit2gtk-4.0.so.37 + 0x26b6a62)
                                                         element-hq/element-desktop#15 0x00007f60702a9278 _ZNK7WebCore12EventContext17handleLocalEventsERNS_5EventENS_11EventTarget16EventInvokePhaseE (libwebkit2gtk-4.0.so.37 + 0x26a9278)
                                                         element-hq/element-desktop#16 0x00007f60702a97d9 _ZN7WebCoreL18dispatchEventInDOMERNS_5EventERKNS_9EventPathE (libwebkit2gtk-4.0.so.37 + 0x26a97d9)
                                                         element-hq/element-desktop#17 0x00007f60702a98c3 _ZN7WebCoreL21dispatchEventWithTypeINS_11EventTargetEEEvRKN3WTF6VectorIPT_Lm0ENS2_15CrashOnOverflowELm16ENS2_10FastMallocEEERNS_5EventE (libwebkit2gtk-4.0.so.37 + 0x26a98c3)
                                                         element-hq/element-desktop#18 0x00007f606faba9a6 _ZN7WebCore10IDBRequest13dispatchEventERNS_5EventE (libwebkit2gtk-4.0.so.37 + 0x1eba9a6)
                                                         element-hq/element-desktop#19 0x00007f60702af112 _ZN7WebCore9EventLoop3runESt8optionalIN3WTF15ApproximateTimeEE (libwebkit2gtk-4.0.so.37 + 0x26af112)
                                                         element-hq/element-desktop#20 0x00007f60703697f3 _ZN7WebCore15WindowEventLoop17didReachTimeToRunEv (libwebkit2gtk-4.0.so.37 + 0x27697f3)
                                                         element-hq/element-desktop#21 0x00007f6070be4eac _ZN7WebCore12ThreadTimers24sharedTimerFiredInternalEv.part.0 (libwebkit2gtk-4.0.so.37 + 0x2fe4eac)
                                                         element-hq/element-desktop#22 0x00007f606ca00d1c _ZZN3WTF7RunLoop9TimerBaseC4ERS0_ENUlPvE_4_FUNES3_ (libjavascriptcoregtk-4.0.so.18 + 0x1a00d1c)
                                                         element-hq/element-desktop#23 0x00007f606ca0171f _ZN3WTF7RunLoopUlP8_GSourcePFiPvES3_E_4_FUNES2_S5_S3_ (libjavascriptcoregtk-4.0.so.18 + 0x1a0171f)
                                                         element-hq/element-desktop#24 0x00007f6068d0df89 g_main_dispatch (libglib-2.0.so.0 + 0x5df89)
                                                         element-hq/element-desktop#25 0x00007f6068d112c7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x612c7)
                                                         element-hq/element-desktop#26 0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#27 0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#28 0x00007f606ecf2bd9 _ZN6WebKit14WebProcessMainEiPPc (libwebkit2gtk-4.0.so.37 + 0x10f2bd9)
                                                         element-hq/element-desktop#29 0x00007f606814d14e __libc_start_call_main (libc.so.6 + 0x2a14e)
                                                         element-hq/element-desktop#30 0x00007f606814d209 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a209)
                                                         element-hq/element-desktop#31 0x0000000000401075 _start (WebKitWebProcess + 0x1075)
                                                         
                                                         Stack trace of thread 147210:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147222:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147166:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147226:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147168:
                                                         #0  0x00007f6068224d1f __poll (libc.so.6 + 0x101d1f)
                                                         element-hq/element-desktop#1  0x00007f6068d1121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                                                         element-hq/element-desktop#2  0x00007f6068d11bcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
                                                         element-hq/element-desktop#3  0x00007f606ca01870 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x1a01870)
                                                         element-hq/element-desktop#4  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#5  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#6  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#7  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147228:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147209:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147213:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147170:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                                                         element-hq/element-desktop#2  0x00007f606332b879 cnd_wait (libgallium-24.2.1.so + 0x12b879)
                                                         element-hq/element-desktop#3  0x00007f60633097ab util_queue_thread_func (libgallium-24.2.1.so + 0x1097ab)
                                                         element-hq/element-desktop#4  0x00007f606332b7a7 impl_thrd_routine (libgallium-24.2.1.so + 0x12b7a7)
                                                         element-hq/element-desktop#5  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#6  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147208:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147218:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147220:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147219:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147224:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147227:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         
                                                         Stack trace of thread 147207:
                                                         #0  0x00007f60681b00ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                                                         element-hq/element-desktop#1  0x00007f60681b2f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                                                         element-hq/element-desktop#2  0x00007f606ca05ce9 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x1a05ce9)
                                                         element-hq/element-desktop#3  0x00007f606c98afeb _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x198afeb)
                                                         element-hq/element-desktop#4  0x00007f606c956179 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEEUlvE_vJEE4callEv (libjavascriptcoregtk-4.0.so.18 + 0x1956179)
                                                         element-hq/element-desktop#5  0x00007f606c991a52 _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1991a52)
                                                         element-hq/element-desktop#6  0x00007f606ca05269 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x1a05269)
                                                         element-hq/element-desktop#7  0x00007f60681b3a42 start_thread (libc.so.6 + 0x90a42)
                                                         element-hq/element-desktop#8  0x00007f606823305c __clone3 (libc.so.6 + 0x11005c)
                                                         ELF object binary architecture: AMD x86-64
Sep 16 13:32:24 austin-desktop systemd[1]: systemd-coredump@3-147230-0.service: Deactivated successfully.
Sep 16 13:32:24 austin-desktop systemd[1]: systemd-coredump@3-147230-0.service: Consumed 10.548s CPU time, 5.8G memory peak.
```
