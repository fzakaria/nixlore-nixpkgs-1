From: "500InternalError" <500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome-shell: Gnome crashes if I lock screen at the activities overview
Date: Thu, 22 May 2025 09:58:56 +0000
Message-ID: <409692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409692
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

If I lock screen with Ctrl+L at activities overview, gnome-shell will crash

### Steps to reproduce

1. Open activities overview
2. Lock screen with Ctrl+L
3. Gnome crashes

### Expected behaviour

Gnome should not crash

### Screenshots

_No response_

### Relevant log output

```console
17:44:44 systemd-coredum: Process 2364 (.gnome-shell-wr) of user 1000 dumped core.

Module libcanberra-pulse.so without build-id.
Module libdav1d.so.7 without build-id.
Module librsvg-2.so.2 without build-id.
Module libpixbufloader_svg.so without build-id.
Module libgiognomeproxy.so without build-id.
Module libkeyutils.so.1 without build-id.
Module libkrb5support.so.0 without build-id.
Module libcom_err.so.3 without build-id.
Module libk5crypto.so.3 without build-id.
Module libkrb5.so.3 without build-id.
Module libgssapi_krb5.so.2 without build-id.
Module libssh2.so.1 without build-id.
Module libduktape.so.207 without build-id.
Module libpxbackend-1.0.so without build-id.
Module libproxy.so.1 without build-id.
Module libmp3lame.so.0 without build-id.
Module libmpg123.so.0 without build-id.
Module libopus.so.0 without build-id.
Module libvorbisenc.so.2 without build-id.
Module libFLAC.so.14 without build-id.
Module libsndfile.so.1 without build-id.
Module libpulsecommon-17.0.so without build-id.
Module libpulse-mainloop-glib.so.0 without build-id.
Module libpulse.so.0 without build-id.
Module libpipewire-module-session-manager.so without build-id.
Module libpipewire-module-metadata.so without build-id.
Module libpipewire-module-adapter.so without build-id.
Module libpipewire-module-client-device.so without build-id.
Module libpipewire-module-client-node.so without build-id.
Module libpipewire-module-protocol-native.so without build-id.
Module libpipewire-module-rt.so without build-id.
Module libspa-dbus.so without build-id.
Module libcrypt.so.2 without build-id.
Module libaccountsservice.so.0 without build-id.
Module libgeocode-glib-2.so.0 without build-id.
Module libgweather-4.so.0 without build-id.
Module libgeoclue-2.so.0 without build-id.
Module libnghttp2.so.14 without build-id.
Module libpsl.so.5 without build-id.
Module libibus-1.0.so.5 without build-id.
Module libsharpyuv.so.0 without build-id.
Module libwebp.so.7 without build-id.
Module libLerc.so.4 without build-id.
Module libdeflate.so.0 without build-id.
Module libjson-glib-1.0.so.0 without build-id.
Module libtiff.so.6 without build-id.
Module libvulkan.so.1 without build-id.
Module libtinysparql-3.0.so.0 without build-id.
Module libepoxy.so.0 without build-id.
Module libharfbuzz-subset.so.0 without build-id.
Module libupower-glib.so.3 without build-id.
Module libgnome-bluetooth-3.0.so.13 without build-id.
Module libspa-journal.so without build-id.
Module libspa-support.so without build-id.
Module libpciaccess.so.0 without build-id.
Module liblzma.so.5 without build-id.
Module libdrm_intel.so.1 without build-id.
Module libdrm_amdgpu.so.1 without build-id.
Module libxshmfence.so.1 without build-id.
Module libxcb-sync.so.1 without build-id.
Module libsensors.so.5 without build-id.
Module libzstd.so.1 without build-id.
Module libxcb-xfixes.so.0 without build-id.
Module libxcb-present.so.0 without build-id.
Module libxcb-dri3.so.0 without build-id.
Module libdconfsettings.so without build-id.
Module libbrotlicommon.so.1 without build-id.
Module libogg.so.0 without build-id.
Module libvorbis.so.0 without build-id.
Module libdatrie.so.1 without build-id.
Module libxml2.so.2 without build-id.
Module libexpat.so.1 without build-id.
Module libbrotlidec.so.1 without build-id.
Module libbz2.so.1 without build-id.
Module libgmp.so.10 without build-id.
Module libnettle.so.8 without build-id.
Module libhogweed.so.6 without build-id.
Module libtasn1.so.6 without build-id.
Module libunistring.so.5 without build-id.
Module libidn2.so.0 without build-id.
Module libgpg-error.so.0 without build-id.
Module libmtdev.so.1 without build-id.
Module libxcb-xkb.so.1 without build-id.
Module libXdmcp.so.6 without build-id.
Module libevdev.so.2 without build-id.
Module libxcb-util.so.1 without build-id.
Module libltdl.so.7 without build-id.
Module libvorbisfile.so.3 without build-id.
Module libGLX.so.0 without build-id.
Module libGLdispatch.so.0 without build-id.
Module libgraphite2.so.3 without build-id.
Module libthai.so.0 without build-id.
Module libpangoft2-1.0.so.0 without build-id.
Module libncursesw.so.6 without build-id.
Module libgcc_s.so.1 without build-id.
Module libnspr4.so without build-id.
Module libplc4.so without build-id.
Module libplds4.so without build-id.
Module libicudata.so.75 without build-id.
Module libicuuc.so.75 without build-id.
Module libicui18n.so.75 without build-id.
Module libseccomp.so.2 without build-id.
Module libxkbregistry.so.0 without build-id.
Module libxcb-shm.so.0 without build-id.
Module libxcb-render.so.0 without build-id.
Module libXrender.so.1 without build-id.
Module libfreetype.so.6 without build-id.
Module libfontconfig.so.1 without build-id.
Module libgnutls.so.30 without build-id.
Module libcap.so.2 without build-id.
Module libgcrypt.so.20 without build-id.
Module libp11-kit.so.0 without build-id.
Module libgck-2.so.2 without build-id.
Module libjpeg.so.62 without build-id.
Module libpng16.so.16 without build-id.
Module libGLESv2.so.2 without build-id.
Module libdrm.so.2 without build-id.
Module libgbm.so.1 without build-id.
Module libinput.so.10 without build-id.
Module libSM.so.6 without build-id.
Module libXtst.so.6 without build-id.
Module libxkbcommon-x11.so.0 without build-id.
Module libxkbfile.so.1 without build-id.
Module libxcb-randr.so.0 without build-id.
Module libICE.so.6 without build-id.
Module libXau.so.6 without build-id.
Module libxcb-res.so.0 without build-id.
Module libxcb.so.1 without build-id.
Module libX11-xcb.so.1 without build-id.
Module libXcursor.so.1 without build-id.
Module libXcomposite.so.1 without build-id.
Module libXinerama.so.1 without build-id.
Module libwacom.so.9 without build-id.
Module libstartup-notification-1.so.0 without build-id.
Module libgudev-1.0.so.0 without build-id.
Module libcanberra.so.0 without build-id.
Module libdisplay-info.so.2 without build-id.
Module libeis.so.1 without build-id.
Module libxkbcommon.so.0 without build-id.
Module liblcms2.so.2 without build-id.
Module libcolord.so.2 without build-id.
Module libXi.so.6 without build-id.
Module libXrandr.so.2 without build-id.
Module libXdamage.so.1 without build-id.
Module libXext.so.6 without build-id.
Module libGL.so.1 without build-id.
Module libEGL.so.1 without build-id.
Module libharfbuzz.so.0 without build-id.
Module libpango-1.0.so.0 without build-id.
Module libpangocairo-1.0.so.0 without build-id.
Module libfribidi.so.0 without build-id.
Module libstdc++.so.6 without build-id.
Module libreadline.so.8 without build-id.
Module libpcre2-8.so.0 without build-id.
Module libffi.so.8 without build-id.
Module libselinux.so.1 without build-id.
Module libz.so.1 without build-id.
Module libXfixes.so.3 without build-id.
Module libnm.so.0 without build-id.
Module libpipewire-0.3.so.0 without build-id.
Module libgcr-4.so.4 without build-id.
Module libpolkit-gobject-1.so.0 without build-id.
Module libpolkit-agent-1.so.0 without build-id.
Module libX11.so.6 without build-id.
Module libgraphene-1.0.so.0 without build-id.
Module libgirepository-1.0.so.1 without build-id.
Stack trace of thread 2364:
#0  0x00007fb01c9ad2d7 st_theme_node_lookup_shadow (libst-16.so + 0x4e2d7)
#1  0x00007fb01c9ad6ef st_theme_node_get_box_shadow (libst-16.so + 0x4e6ef)
#2  0x00007fb01c9ae53b st_theme_node_get_paint_box (libst-16.so + 0x4f53b)
#3  0x00007fb01c9b572b st_theme_node_transition_get_paint_box (libst-16.so + 0x5672b)
#4  0x00007fb01c9b8f97 st_widget_get_paint_volume (libst-16.so + 0x59f97)
#5  0x00007fb01cd7eaa2 ensure_paint_volume (libmutter-clutter-16.so.0 + 0x3faa2)
#6  0x00007fb01cd8740b clutter_actor_get_paint_volume (libmutter-clutter-16.so.0 + 0x4840b)
#7  0x00007fb01cd874a2 clutter_actor_get_transformed_paint_volume (libmutter-clutter-16.so.0 + 0x484a2)
#8  0x00007fb01c9b907a st_widget_get_paint_volume (libst-16.so + 0x5a07a)
#9  0x00007fb01cd7eaa2 ensure_paint_volume (libmutter-clutter-16.so.0 + 0x3faa2)
#10 0x00007fb01cd8740b clutter_actor_get_paint_volume (libmutter-clutter-16.so.0 + 0x4840b)
#11 0x00007fb01cd874a2 clutter_actor_get_transformed_paint_volume (libmutter-clutter-16.so.0 + 0x484a2)
#12 0x00007fb01c9b907a st_widget_get_paint_volume (libst-16.so + 0x5a07a)
#13 0x00007fb01cd7eaa2 ensure_paint_volume (libmutter-clutter-16.so.0 + 0x3faa2)
#14 0x00007fb01cd8740b clutter_actor_get_paint_volume (libmutter-clutter-16.so.0 + 0x4840b)
#15 0x00007fb01cd874a2 clutter_actor_get_transformed_paint_volume (libmutter-clutter-16.so.0 + 0x484a2)
#16 0x00007fb01c9b907a st_widget_get_paint_volume (libst-16.so + 0x5a07a)
#17 0x00007fb01c9b658e st_viewport_get_paint_volume (libst-16.so + 0x5758e)
#18 0x00007fb01cd7eaa2 ensure_paint_volume (libmutter-clutter-16.so.0 + 0x3faa2)
#19 0x00007fb01cd8740b clutter_actor_get_paint_volume (libmutter-clutter-16.so.0 + 0x4840b)
#20 0x00007fb01cd874a2 clutter_actor_get_transformed_paint_volume (libmutter-clutter-16.so.0 + 0x484a2)
#21 0x00007fb01c9b907a st_widget_get_paint_volume (libst-16.so + 0x5a07a)
#22 0x00007fb01cd7eaa2 ensure_paint_volume (libmutter-clutter-16.so.0 + 0x3faa2)
#23 0x00007fb01cd8f3b0 clutter_actor_finish_layout (libmutter-clutter-16.so.0 + 0x503b0)
#24 0x00007fb01cd8f38e clutter_actor_finish_layout (libmutter-clutter-16.so.0 + 0x5038e)
#25 0x00007fb01cd8f38e clutter_actor_finish_layout (libmutter-clutter-16.so.0 + 0x5038e)
#26 0x00007fb01cd8f38e clutter_actor_finish_layout (libmutter-clutter-16.so.0 + 0x5038e)
#27 0x00007fb01cd8f38e clutter_actor_finish_layout (libmutter-clutter-16.so.0 + 0x5038e)
#28 0x00007fb01cd8f38e clutter_actor_finish_layout (libmutter-clutter-16.so.0 + 0x5038e)
#29 0x00007fb01cddbbb5 clutter_stage_finish_layout (libmutter-clutter-16.so.0 + 0x9cbb5)
#30 0x00007fb01cdde8d8 handle_frame_clock_frame (libmutter-clutter-16.so.0 + 0x9f8d8)
#31 0x00007fb01cdb30e5 frame_clock_source_dispatch (libmutter-clutter-16.so.0 + 0x740e5)
#32 0x00007fb01d30181e g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x6181e)
#33 0x00007fb01d303a90 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63a90)
#34 0x00007fb01d304507 g_main_loop_run (libglib-2.0.so.0 + 0x64507)
#35 0x00007fb01cb23e0e meta_context_run_main_loop (libmutter-16.so.0 + 0x123e0e)
#36 0x00007fb01d210052 ffi_call_unix64 (libffi.so.8 + 0xa052)
#37 0x00007fb01d20e5cd ffi_call_int (libffi.so.8 + 0x85cd)
#38 0x00007fb01d20f56e ffi_call (libffi.so.8 + 0x956e)
#39 0x00007fb01cf153d9 _ZN3Gjs8Function6invokeEP9JSContextRKN2JS8CallArgsENS3_6HandleIP8JSObjectEEP11_GIArgument.localalias (libgjs.so.0 + 0xc23d9)
#40 0x00007fb01cf1602a _ZN3Gjs8Function4callEP9JSContextjPN2JS5ValueE (libgjs.so.0 + 0xc302a)
#41 0x00007fb01ab578bf _ZN2js23InternalCallOrConstructEP9JSContextRKN2JS8CallArgsENS_14MaybeConstructENS_10CallReasonE (libmozjs-128.so + 0x1578bf)
#42 0x00007fb01ab49430 _ZN2js9InterpretEP9JSContextRNS_8RunStateE (libmozjs-128.so + 0x149430)
#43 0x00007fb01ab575c3 _ZN2js9RunScriptEP9JSContextRNS_8RunStateE (libmozjs-128.so + 0x1575c3)
#44 0x00007fb01ab57b90 _ZN2js23InternalCallOrConstructEP9JSContextRKN2JS8CallArgsENS_14MaybeConstructENS_10CallReasonE (libmozjs-128.so + 0x157b90)
#45 0x00007fb01ab57e09 _ZN2js4CallEP9JSContextN2JS6HandleINS2_5ValueEEES5_RKNS_13AnyInvokeArgsENS2_13MutableHandleIS4_EENS_10CallReasonE (libmozjs-128.so + 0x157e09)
#46 0x00007fb01ac0d873 _ZN2JS4CallEP9JSContextNS_6HandleINS_5ValueEEES4_RKNS_16HandleValueArrayENS_13MutableHandleIS3_EE (libmozjs-128.so + 0x20d873)
#47 0x00007fb01cf65a2e _ZN17GjsContextPrivate18run_main_loop_hookEv.localalias (libgjs.so.0 + 0x112a2e)
#48 0x00007fb01cf68f3f _ZN17GjsContextPrivate11eval_moduleEPKcPh.localalias (libgjs.so.0 + 0x115f3f)
#49 0x00007fb01cf690f4 gjs_context_eval_module (libgjs.so.0 + 0x1160f4)
#50 0x00007fb01cf69201 gjs_context_eval_module_file (libgjs.so.0 + 0x116201)
#51 0x00000000004039c2 main (/nix/store/3mir9zlr3vdwagf816r3lmx1img0pj0l-gnome-shell-48.1/bin/.gnome-shell-wrapped + 0x39c2)
#52 0x00007fb01c62a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
#53 0x00007fb01c62a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
#54 0x0000000000403ce5 _start (/nix/store/3mir9zlr3vdwagf816r3lmx1img0pj0l-gnome-shell-48.1/bin/.gnome-shell-wrapped + 0x3ce5)

Stack trace of thread 2386:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2370:
#0  0x00007fb01c70de0e ppoll (libc.so.6 + 0x10de0e)
#1  0x00007fb01d303b8b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b8b)
#2  0x00007fb01d3042bc g_main_context_iteration (libglib-2.0.so.0 + 0x642bc)
#3  0x00007fb01d304311 glib_worker_main (libglib-2.0.so.0 + 0x64311)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2369:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007fb01d335600 g_cond_wait (libglib-2.0.so.0 + 0x95600)
#2  0x00007fb01d2c97ab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297ab)
#3  0x00007fb01d335ff0 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x95ff0)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2384:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2382:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2433:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2388:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2372:
#0  0x00007fb01c70de0e ppoll (libc.so.6 + 0x10de0e)
#1  0x00007fb01d303b8b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b8b)
#2  0x00007fb01d304507 g_main_loop_run (libglib-2.0.so.0 + 0x64507)
#3  0x00007fb01d136aa6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x136aa6)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2397:
#0  0x00007fb01c70de0e ppoll (libc.so.6 + 0x10de0e)
#1  0x00007fb01d303b8b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b8b)
#2  0x00007fb01d304507 g_main_loop_run (libglib-2.0.so.0 + 0x64507)
#3  0x00007fb01cc1b5a2 thread_impl_func (libmutter-16.so.0 + 0x21b5a2)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2380:
#0  0x00007fb01c70de0e ppoll (libc.so.6 + 0x10de0e)
#1  0x00007fb01d303b8b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b8b)
#2  0x00007fb01d3042bc g_main_context_iteration (libglib-2.0.so.0 + 0x642bc)
#3  0x00007fb0143d1e6d dconf_gdbus_worker_thread (libdconfsettings.so + 0xce6d)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2385:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2387:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2381:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2383:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fb01b5e2187 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe2187)
#3  0x00007fb01ac50c85 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x250c85)
#4  0x00007fb01ac50d21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x250d21)
#5  0x00007fb01ac50387 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x250387)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2458:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2460:
#0  0x00007fb01c70de0e ppoll (libc.so.6 + 0x10de0e)
#1  0x00007fb01d303b8b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b8b)
#2  0x00007fb01d304507 g_main_loop_run (libglib-2.0.so.0 + 0x64507)
#3  0x00007fb01cc172ad input_thread (libmutter-16.so.0 + 0x2172ad)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2860:
#0  0x00007fb01c71c29e epoll_wait (libc.so.6 + 0x11c29e)
#1  0x00007fb0056a6082 impl_pollfd_wait (libspa-support.so + 0x1d082)
#2  0x00007fb005690d6d loop_iterate (libspa-support.so + 0x7d6d)
#3  0x00007fb01c31d485 do_loop (libpipewire-0.3.so.0 + 0xb8485)
#4  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#5  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2436:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5334:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2457:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5340:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5329:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 12980:
#0  0x00007fb01c70d80f __poll (libc.so.6 + 0x10d80f)
#1  0x00007faf969a2bb1 poll_func (libpulse.so.0 + 0x37bb1)
#2  0x00007faf96993b94 pa_mainloop_poll (libpulse.so.0 + 0x28b94)
#3  0x00007faf96994266 pa_mainloop_iterate (libpulse.so.0 + 0x29266)
#4  0x00007faf96994330 pa_mainloop_run (libpulse.so.0 + 0x29330)
#5  0x00007faf969a2c97 thread (libpulse.so.0 + 0x37c97)
#6  0x00007faf9693b30f internal_thread_func (libpulsecommon-17.0.so + 0x6030f)
#7  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#8  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5330:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5337:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5336:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5335:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5333:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5338:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5331:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5332:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5339:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5341:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5342:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2454:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2437:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2440:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5343:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 29667:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007fb01d335ab0 g_cond_wait_until (libglib-2.0.so.0 + 0x95ab0)
#2  0x00007fb01d2c977b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2977b)
#3  0x00007fb01d336392 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x96392)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2441:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 5344:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007faf8cfbe345 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h6fa340bb898118f2E (librsvg-2.so.2 + 0x3be345)
#2  0x00007faf8ccbd383 _ZN10rayon_core5sleep5Sleep5sleep17h500c682c6e12b8bcE (librsvg-2.so.2 + 0xbd383)
#3  0x00007faf8ccbcd43 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hc201a9e0393fa063E (librsvg-2.so.2 + 0xbcd43)
#4  0x00007faf8ce9f97b _ZN10rayon_core8registry13ThreadBuilder3run17hb90af55dd7e6be76E (librsvg-2.so.2 + 0x29f97b)
#5  0x00007faf8cea524a _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h044f471e14772088E (librsvg-2.so.2 + 0x2a524a)
#6  0x00007faf8cea3dd1 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h8c9ad7949e39bd69E (librsvg-2.so.2 + 0x2a3dd1)
#7  0x00007faf8cfe18fb _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (librsvg-2.so.2 + 0x3e18fb)
#8  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#9  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2452:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 29669:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007fb01d335ab0 g_cond_wait_until (libglib-2.0.so.0 + 0x95ab0)
#2  0x00007fb01d2c977b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2977b)
#3  0x00007fb01d336392 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x96392)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2442:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2439:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2453:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 2456:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 3001:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007fb01d335600 g_cond_wait (libglib-2.0.so.0 + 0x95600)
#2  0x00007fb01d2c97ab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297ab)
#3  0x00007fb01d2c9c67 g_async_queue_pop (libglib-2.0.so.0 + 0x29c67)
#4  0x00007fb019677231 fc_thread_func (libpangoft2-1.0.so.0 + 0xe231)
#5  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#6  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#7  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 29668:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007fb01d335ab0 g_cond_wait_until (libglib-2.0.so.0 + 0x95ab0)
#2  0x00007fb01d2c977b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2977b)
#3  0x00007fb01d336392 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x96392)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 29670:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007fb01d335ab0 g_cond_wait_until (libglib-2.0.so.0 + 0x95ab0)
#2  0x00007fb01d2c977b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2977b)
#3  0x00007fb01d336392 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x96392)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 3158:
#0  0x00007fb01c69438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
#1  0x00007fb01c697010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
#2  0x00007fafedbd3179 cnd_wait (libgallium-25.0.6.so + 0x5d3179)
#3  0x00007fafedb9d12b util_queue_thread_func (libgallium-25.0.6.so + 0x59d12b)
#4  0x00007fafedbd30a7 impl_thrd_routine (libgallium-25.0.6.so + 0x5d30a7)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)

Stack trace of thread 29666:
#0  0x00007fb01c719a1d syscall (libc.so.6 + 0x119a1d)
#1  0x00007fb01d335ab0 g_cond_wait_until (libglib-2.0.so.0 + 0x95ab0)
#2  0x00007fb01d2c977b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2977b)
#3  0x00007fb01d336392 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x96392)
#4  0x00007fb01d335d19 g_thread_proxy (libglib-2.0.so.0 + 0x95d19)
#5  0x00007fb01c697e63 start_thread (libc.so.6 + 0x97e63)
#6  0x00007fb01c71bdbc __clone3 (libc.so.6 + 0x11bdbc)
ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source`


### Notify maintainers

@NixOS/gnome


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409692
