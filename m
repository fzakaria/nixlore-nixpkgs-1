From: "UnlimitedCookies" <UnlimitedCookies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome-shell: Gnome crashes if I lock screen at the activities overview
Date: Fri, 05 Sep 2025 21:05:11 +0000
Message-ID: <409692.c3259744553@nixpkgs.nixlore.dev>
In-Reply-To: <409692@nixpkgs.nixlore.dev>
References: <409692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409692#issuecomment-3259744553
X-GitHub-Login: UnlimitedCookies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be getting a very similar kind of issue, but it's intermittent such that it is not exhibiting this behavior on every lock. I'm on a recent version of unstable as well. Are there more steps we can undertake to troubleshoot? And I think @500InternalError was talking about `Super + L` instead of `CTRL + L`, but that might be fairly unimportant.

Here's my log:
```
Sep 05 22:17:20 nixos systemd-coredump[556068]: Process 2791 (.gnome-shell-wr) of user 1000 dumped core.
                                                
                                                Module libatomic.so.1 without build-id.
                                                Module libnuma.so.1 without build-id.
                                                Module libx265.so.215 without build-id.
                                                Module libcanberra-pulse.so without build-id.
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
                                                Module p11-kit-trust.so without build-id.
                                                Module libgiognutls.so without build-id.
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
                                                Module libcrypt.so.2 without build-id.
                                                Module libaccountsservice.so.0 without build-id.
                                                Module libgeocode-glib-2.so.0 without build-id.
                                                Module libgweather-4.so.0 without build-id.
                                                Module libgeoclue-2.so.0 without build-id.
                                                Module libnghttp2.so.14 without build-id.
                                                Module libpsl.so.5 without build-id.
                                                Module libibus-1.0.so.5 without build-id.
                                                Module liblzo2.so.2 without build-id.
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
                                                Module libxcb-present.so.0 without build-id.
                                                Module libxcb-dri3.so.0 without build-id.
                                                Module libxcb-xfixes.so.0 without build-id.
                                                Module libdconfsettings.so without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libogg.so.0 without build-id.
                                                Module libvorbis.so.0 without build-id.
                                                Module libdatrie.so.1 without build-id.
                                                Module libxml2.so.16 without build-id.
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
                                                Stack trace of thread 2898:
                                                #0  0x00007feeb002da97 meta_thread_is_in_impl_task (libmutter-16.so.0 + 0x22da97)
                                                #1  0x00007feeb000dad5 meta_kms_impl_device_get_fd (libmutter-16.so.0 + 0x20dad5)
                                                #2  0x00007feeb0011ed8 meta_kms_mode_create_blob_id (libmutter-16.so.0 + 0x211ed8)
                                                #3  0x00007feeb0006cba meta_kms_impl_device_atomic_process_update (libmutter-16.so.0 + 0x206cba)
                                                #4  0x00007feeb000c77b do_process (libmutter-16.so.0 + 0x20c77b)
                                                #5  0x00007feeb000e9a5 meta_kms_impl_device_process_update (libmutter-16.so.0 + 0x20e9a5)
                                                #6  0x00007feeb002b4a5 meta_thread_impl_dispatch (libmutter-16.so.0 + 0x22b4a5)
                                                #7  0x00007feeb002b5d8 impl_source_dispatch (libmutter-16.so.0 + 0x22b5d8)
                                                #8  0x00007feeb0703f6d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62f6d)
                                                #9  0x00007feeb07062b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x652b8)
                                                #10 0x00007feeb0706da7 g_main_loop_run (libglib-2.0.so.0 + 0x65da7)
                                                #11 0x00007feeb002cafb thread_impl_func (libmutter-16.so.0 + 0x22cafb)
                                                #12 0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #13 0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #14 0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2791:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007feeb07395b9 g_cond_wait (libglib-2.0.so.0 + 0x985b9)
                                                #2  0x00007feeb002c11b run_impl_task_sync_kernel (libmutter-16.so.0 + 0x22c11b)
                                                #3  0x00007feeb0004e7e meta_kms_device_process_update_sync (libmutter-16.so.0 + 0x204e7e)
                                                #4  0x00007feeb001ff68 post_mode_set_updates.isra.0 (libmutter-16.so.0 + 0x21ff68)
                                                #5  0x00007feeb0022884 meta_renderer_native_post_mode_set_updates (libmutter-16.so.0 + 0x222884)
                                                #6  0x00007feeb0017a68 maybe_post_next_frame (libmutter-16.so.0 + 0x217a68)
                                                #7  0x00007feeb00198ee meta_onscreen_native_swap_buffers_with_damage (libmutter-16.so.0 + 0x2198ee)
                                                #8  0x00007feeaf9af08f cogl_onscreen_swap_buffers_with_damage (libmutter-cogl-16.so.0 + 0x4b08f)
                                                #9  0x00007feeaff00256 meta_stage_impl_redraw_view (libmutter-16.so.0 + 0x100256)
                                                #10 0x00007feeb002a687 meta_stage_native_redraw_view (libmutter-16.so.0 + 0x22a687)
                                                #11 0x00007feeb01e5855 handle_frame_clock_frame (libmutter-clutter-16.so.0 + 0xa3855)
                                                #12 0x00007feeb01b8318 frame_clock_source_dispatch (libmutter-clutter-16.so.0 + 0x76318)
                                                #13 0x00007feeb0703f6d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62f6d)
                                                #14 0x00007feeb07062b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x652b8)
                                                #15 0x00007feeb0706da7 g_main_loop_run (libglib-2.0.so.0 + 0x65da7)
                                                #16 0x00007feeaff2cf8b meta_context_run_main_loop (libmutter-16.so.0 + 0x12cf8b)
                                                #17 0x00007feeaf21d052 ffi_call_unix64 (libffi.so.8 + 0xa052)
                                                #18 0x00007feeaf21b60d ffi_call_int (libffi.so.8 + 0x860d)
                                                #19 0x00007feeaf21c5ae ffi_call (libffi.so.8 + 0x95ae)
                                                #20 0x00007feeb03199c5 _ZN3Gjs8Function6invokeEP9JSContextRKN2JS8CallArgsENS3_6HandleIP8JSObjectEEP11_GIArgument.localalias (libgjs.so.0 + 0xc39c5)
                                                #21 0x00007feeb031a647 _ZN3Gjs8Function4callEP9JSContextjPN2JS5ValueE (libgjs.so.0 + 0xc4647)
                                                #22 0x00007feeadf5c7bf _ZN2js23InternalCallOrConstructEP9JSContextRKN2JS8CallArgsENS_14MaybeConstructENS_10CallReasonE (libmozjs-128.so + 0x15c7bf)
                                                #23 0x00007feeadf4e330 _ZN2js9InterpretEP9JSContextRNS_8RunStateE (libmozjs-128.so + 0x14e330)
                                                #24 0x00007feeadf5c4c3 _ZN2js9RunScriptEP9JSContextRNS_8RunStateE (libmozjs-128.so + 0x15c4c3)
                                                #25 0x00007feeadf5ca90 _ZN2js23InternalCallOrConstructEP9JSContextRKN2JS8CallArgsENS_14MaybeConstructENS_10CallReasonE (libmozjs-128.so + 0x15ca90)
                                                #26 0x00007feeadf5cd09 _ZN2js4CallEP9JSContextN2JS6HandleINS2_5ValueEEES5_RKNS_13AnyInvokeArgsENS2_13MutableHandleIS4_EENS_10CallReasonE (libmozjs-128.so + 0x15cd09)
                                                #27 0x00007feeae012673 _ZN2JS4CallEP9JSContextNS_6HandleINS_5ValueEEES4_RKNS_16HandleValueArrayENS_13MutableHandleIS3_EE (libmozjs-128.so + 0x212673)
                                                #28 0x00007feeb036c402 _ZN17GjsContextPrivate18run_main_loop_hookEv.localalias (libgjs.so.0 + 0x116402)
                                                #29 0x00007feeb036fa1f _ZN17GjsContextPrivate11eval_moduleEPKcPh.localalias (libgjs.so.0 + 0x119a1f)
                                                #30 0x00007feeb036fbc9 gjs_context_eval_module (libgjs.so.0 + 0x119bc9)
                                                #31 0x00007feeb036fcd9 gjs_context_eval_module_file (libgjs.so.0 + 0x119cd9)
                                                #32 0x00000000004039be main (/nix/store/6h477ri7m5b3g1rx9r0s8ccm3l5dkkrh-gnome-shell-48.4/bin/.gnome-shell-wrapped + 0x39be)
                                                #33 0x00007feeafa2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                #34 0x00007feeafa2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                #35 0x0000000000403cd5 _start (/nix/store/6h477ri7m5b3g1rx9r0s8ccm3l5dkkrh-gnome-shell-48.4/bin/.gnome-shell-wrapped + 0x3cd5)
                                                
                                                Stack trace of thread 2842:
                                                #0  0x00007feeafb14a10 ppoll (libc.so.6 + 0x114a10)
                                                #1  0x00007feeb07063a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                                                #2  0x00007feeb0706b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                                                #3  0x00007feeb0706ba1 glib_worker_main (libglib-2.0.so.0 + 0x65ba1)
                                                #4  0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2845:
                                                #0  0x00007feeafb14a10 ppoll (libc.so.6 + 0x114a10)
                                                #1  0x00007feeb07063a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                                                #2  0x00007feeb0706da7 g_main_loop_run (libglib-2.0.so.0 + 0x65da7)
                                                #3  0x00007feeb053f64e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x13f64e)
                                                #4  0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2861:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2859:
                                                #0  0x00007feeafb14a10 ppoll (libc.so.6 + 0x114a10)
                                                #1  0x00007feeb07063a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                                                #2  0x00007feeb0706b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                                                #3  0x00007feea952336d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd36d)
                                                #4  0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2841:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007feeb07395b9 g_cond_wait (libglib-2.0.so.0 + 0x985b9)
                                                #2  0x00007feeb06cab7b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b7b)
                                                #3  0x00007feeb073a01f g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9901f)
                                                #4  0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2860:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468922:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2922:
                                                #0  0x00007feeafb14a10 ppoll (libc.so.6 + 0x114a10)
                                                #1  0x00007feeb07063a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                                                #2  0x00007feeb0706da7 g_main_loop_run (libglib-2.0.so.0 + 0x65da7)
                                                #3  0x00007feeb002850c input_thread (libmutter-16.so.0 + 0x22850c)
                                                #4  0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2866:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 556066:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007feeb0739aa0 g_cond_wait_until (libglib-2.0.so.0 + 0x98aa0)
                                                #2  0x00007feeb06cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
                                                #3  0x00007feeb073a3ca g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x993ca)
                                                #4  0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2862:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468921:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2904:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007fee89241a89 cnd_wait (libgallium-25.2.1.so + 0x641a89)
                                                #3  0x00007fee89209bcb util_queue_thread_func (libgallium-25.2.1.so + 0x609bcb)
                                                #4  0x00007fee892419b8 impl_thrd_routine (libgallium-25.2.1.so + 0x6419b8)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2865:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2919:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007fee89241a89 cnd_wait (libgallium-25.2.1.so + 0x641a89)
                                                #3  0x00007fee89209bcb util_queue_thread_func (libgallium-25.2.1.so + 0x609bcb)
                                                #4  0x00007fee892419b8 impl_thrd_routine (libgallium-25.2.1.so + 0x6419b8)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2864:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468920:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468919:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2905:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007fee89241a89 cnd_wait (libgallium-25.2.1.so + 0x641a89)
                                                #3  0x00007fee89209bcb util_queue_thread_func (libgallium-25.2.1.so + 0x609bcb)
                                                #4  0x00007fee892419b8 impl_thrd_routine (libgallium-25.2.1.so + 0x6419b8)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2863:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468918:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2920:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007fee89241a89 cnd_wait (libgallium-25.2.1.so + 0x641a89)
                                                #3  0x00007fee89209bcb util_queue_thread_func (libgallium-25.2.1.so + 0x609bcb)
                                                #4  0x00007fee892419b8 impl_thrd_routine (libgallium-25.2.1.so + 0x6419b8)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2921:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007fee89241a89 cnd_wait (libgallium-25.2.1.so + 0x641a89)
                                                #3  0x00007fee89209bcb util_queue_thread_func (libgallium-25.2.1.so + 0x609bcb)
                                                #4  0x00007fee892419b8 impl_thrd_routine (libgallium-25.2.1.so + 0x6419b8)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468917:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 3312:
                                                #0  0x00007feeafb231fa epoll_wait (libc.so.6 + 0x1231fa)
                                                #1  0x00007fee983590a2 impl_pollfd_wait (libspa-support.so + 0x1e0a2)
                                                #2  0x00007fee98342f5f loop_iterate (libspa-support.so + 0x7f5f)
                                                #3  0x00007feeaf707827 do_loop (libpipewire-0.3.so.0 + 0xbe827)
                                                #4  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #5  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2918:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007fee89241a89 cnd_wait (libgallium-25.2.1.so + 0x641a89)
                                                #3  0x00007fee89209bcb util_queue_thread_func (libgallium-25.2.1.so + 0x609bcb)
                                                #4  0x00007fee892419b8 impl_thrd_routine (libgallium-25.2.1.so + 0x6419b8)
                                                #5  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #6  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468916:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 2867:
                                                #0  0x00007feeafa97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                #1  0x00007feeafa99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                #2  0x00007feeae9e53c7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xbe53c7)
                                                #3  0x00007feeae055985 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x255985)
                                                #4  0x00007feeae055a21 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x255a21)
                                                #5  0x00007feeae055087 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x255087)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 73824:
                                                #0  0x00007feeafb1443d __poll (libc.so.6 + 0x11443d)
                                                #1  0x00007fee541925d2 poll_func (libpulse.so.0 + 0x385d2)
                                                #2  0x00007fee541830a4 pa_mainloop_poll (libpulse.so.0 + 0x290a4)
                                                #3  0x00007fee54183793 pa_mainloop_iterate (libpulse.so.0 + 0x29793)
                                                #4  0x00007fee54183870 pa_mainloop_run (libpulse.so.0 + 0x29870)
                                                #5  0x00007fee541926bb thread (libpulse.so.0 + 0x386bb)
                                                #6  0x00007fee54137b87 internal_thread_func (libpulsecommon-17.0.so + 0x61b87)
                                                #7  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #8  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 3355:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007feeb07395b9 g_cond_wait (libglib-2.0.so.0 + 0x985b9)
                                                #2  0x00007feeb06cab7b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b7b)
                                                #3  0x00007feeb06cb058 g_async_queue_pop (libglib-2.0.so.0 + 0x2a058)
                                                #4  0x00007feeaca19515 fc_thread_func (libpangoft2-1.0.so.0 + 0xe515)
                                                #5  0x00007feeb0739d2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                                                #6  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #7  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                
                                                Stack trace of thread 468915:
                                                #0  0x00007feeafb208bd syscall (libc.so.6 + 0x1208bd)
                                                #1  0x00007fee4f5c0c75 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c75)
                                                #2  0x00007fee4f2c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17heb7c52f9d9276765E (librsvg-2.so.2 + 0xc0ce9)
                                                #3  0x00007fee4f2c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hb121330164584a2aE (librsvg-2.so.2 + 0xc05e4)
                                                #4  0x00007fee4f49be8b _ZN10rayon_core8registry13ThreadBuilder3run17h9d1e0f637d6a3a49E (librsvg-2.so.2 + 0x29be8b)
                                                #5  0x00007fee4f49e8c9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebc761138250af4cE (librsvg-2.so.2 + 0x29e8c9)
                                                #6  0x00007fee4f49f74d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf772a3009583a0bfE (librsvg-2.so.2 + 0x29f74d)
                                                #7  0x00007fee4f5dcd07 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcd07)
                                                #8  0x00007feeafa9a97a start_thread (libc.so.6 + 0x9a97a)
                                                #9  0x00007feeafb22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                ELF object binary architecture: AMD x86-64
░░ Subject: Process 2791 (.gnome-shell-wr) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░ 
░░ Process 2791 (.gnome-shell-wr) crashed and dumped core.
░░ 
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
```
