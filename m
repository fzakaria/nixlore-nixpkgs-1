From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-desktop/kwin: kwin crashing on login
Date: Thu, 26 Jun 2025 08:16:19 +0000
Message-ID: <420137.c3007609893@nixpkgs.nixlore.dev>
In-Reply-To: <420137@nixpkgs.nixlore.dev>
References: <420137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420137#issuecomment-3007609893
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
           PID: 3466 (.kwin_wayland-w)
           UID: 1000 (sven)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2025-06-26 10:06:43 CEST (9min ago)
  Command Line: /nix/store/1m3w00l61djzx7gc4igsl3r5dmxs8vyx-kwin-6.4.1/bin/kwin_wayland --wayland-fd 7 --socket wayland-0 --xwayland-fd 8 --xwayland-fd 9 --xwayland-display :0 --xwayland-xauthority /run/user/1000/xauth_ZLIwxx --xwayland
    Executable: /nix/store/1m3w00l61djzx7gc4igsl3r5dmxs8vyx-kwin-6.4.1/bin/.kwin_wayland-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/plasma-kwin_wayland.service
          Unit: user@1000.service
     User Unit: plasma-kwin_wayland.service
         Slice: user-1000.slice
     Owner UID: 1000 (sven)
       Boot ID: abd5bd30a7274e869e97994dfe7cdd7c
    Machine ID: 7d12db41181442f0b3962c997cfecc69
      Hostname: Yon
       Storage: /var/lib/systemd/coredump/core.\x2ekwin_wayland-w.1000.abd5bd30a7274e869e97994dfe7cdd7c.3466.1750925203000000.zst (present)
  Size on Disk: 8.6M
       Message: Process 3466 (.kwin_wayland-w) of user 1000 dumped core.
                
                Module libxcb-damage.so.0 without build-id.
                Module libeis.so.1 without build-id.
                Module libpipewire-module-session-manager.so without build-id.
                Module libpipewire-module-metadata.so without build-id.
                Module libpipewire-module-adapter.so without build-id.
                Module libpipewire-module-client-device.so without build-id.
                Module libpipewire-module-client-node.so without build-id.
                Module libpipewire-module-protocol-native.so without build-id.
                Module libpipewire-module-rt.so without build-id.
                Module libspa-dbus.so without build-id.
                Module libspa-journal.so without build-id.
                Module libspa-support.so without build-id.
                Module libpipewire-0.3.so.0 without build-id.
                Module libGL.so.1 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libunistring.so.5 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libduktape.so.207 without build-id.
                Module libgudev-1.0.so.0 without build-id.
                Module libxcb-util.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libXi.so.6 without build-id.
                Module libwacom.so.9 without build-id.
                Module libevdev.so.2 without build-id.
                Module libmtdev.so.1 without build-id.
                Module libxcb-image.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbis.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libvulkan.so without build-id.
                Module libXfixes.so.3 without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxcvt.so.0 without build-id.
                Module libdisplay-info.so.2 without build-id.
                Module libxcb-xinput.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libinput.so.10 without build-id.
                Module libgbm.so.1 without build-id.
                Module libxcb-xinerama.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libxcb-cursor.so.0 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libEGL.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libbz2.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libcap.so.2 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libqaccessibilityclient-qt6.so.0 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxcb-shape.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-composite.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Stack trace of thread 3466:
                #0  0x00007f77a9e9cf3c __pthread_kill_implementation (libc.so.6 + 0x9cf3c)
                #1  0x00007f77a9e4190e raise (libc.so.6 + 0x4190e)
                #2  0x00007f77ae7856f3 _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x56f3)
                #3  0x00007f77a9e419c0 __restore_rt (libc.so.6 + 0x419c0)
                #4  0x00007f77ae304048 _ZN4KWin6DrmGpuC2EPNS_10DrmBackendEiOSt10unique_ptrINS_9DrmDeviceESt14default_deleteIS4_EE (libkwin.so.6 + 0x704048)
                #5  0x00007f77ae2c5ffe _ZN4KWin10DrmBackend6addGpuERK7QString (libkwin.so.6 + 0x6c5ffe)
                #6  0x00007f77ae2c6cb8 _ZN4KWin10DrmBackend15handleUdevEventEv (libkwin.so.6 + 0x6c6cb8)
                #7  0x00007f77aa8207ee _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x2207ee)
                #8  0x00007f77aa82f493 _ZN15QSocketNotifier9activatedE17QSocketDescriptorNS_4TypeENS_14QPrivateSignalE (libQt6Core.so.6 + 0x22f493)
                #9  0x00007f77aa82fd2b _ZN15QSocketNotifier5eventEP6QEvent (libQt6Core.so.6 + 0x22fd2b)
                #10 0x00007f77abda19fd _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a19fd)
                #11 0x00007f77aa7b4408 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1b4408)
                #12 0x00007f77aa990dc6 _ZN27QEventDispatcherUNIXPrivate23activateSocketNotifiersEv (libQt6Core.so.6 + 0x390dc6)
                #13 0x00007f77aa9917b6 _ZN20QEventDispatcherUNIX13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x3917b6)
                #14 0x00007f77ab5f2bb2 _ZN23QUnixEventDispatcherQPA13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Gui.so.6 + 0x7f2bb2)
                #15 0x00007f77aa7c2d2b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c2d2b)
                #16 0x00007f77aa7bdf21 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1bdf21)
                #17 0x0000000000448d9e main (/nix/store/1m3w00l61djzx7gc4igsl3r5dmxs8vyx-kwin-6.4.1/bin/.kwin_wayland-wrapped + 0x48d9e)
                #18 0x00007f77a9e2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #19 0x00007f77a9e2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #20 0x000000000044c6d5 _start (/nix/store/1m3w00l61djzx7gc4igsl3r5dmxs8vyx-kwin-6.4.1/bin/.kwin_wayland-wrapped + 0x4c6d5)
                
                Stack trace of thread 3477:
                #0  0x00007f77a9f14d90 ppoll (libc.so.6 + 0x114d90)
                #1  0x00007f77a98663a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                #2  0x00007f77a9866b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                #3  0x00007f77aaad5dd3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4d5dd3)
                #4  0x00007f77aa7c2d2b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c2d2b)
                #5  0x00007f77aa8e7b25 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e7b25)
                #6  0x00007f77ab96e7e1 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x427e1)
                #7  0x00007f77aa98e939 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38e939)
                #8  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #9  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3507:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3511:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3510:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3509:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3508:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3513:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3512:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3521:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e9a632 pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x9a632)
                #2  0x00007f77ae2d7128 _ZZN4KWin15DrmCommitThreadC4EPNS_6DrmGpuERK7QStringENKUlvE_clEv (libkwin.so.6 + 0x6d7128)
                #3  0x00007f77ae2d78b6 _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZN7QThread6createIZN4KWin15DrmCommitThreadC4EPNSF_6DrmGpuERK7QStringEUlvE_JEEEPSD_OT_DpOT0_EUlDpOT_E_EEEEvEEE9_M_invokeERKSt9_Any_data (libkwin.so.6 + 0x6d78b6)
                #4  0x00007f77ae2d7b1e _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb (libkwin.so.6 + 0x6d7b1e)
                #5  0x00007f77a9ea048b __pthread_once_slow.isra.0 (libc.so.6 + 0xa048b)
                #6  0x00007f77a9ea0501 pthread_once@GLIBC_2.2.5 (libc.so.6 + 0xa0501)
                #7  0x00007f77ae2d3e0b _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZN7QThread6createIZN4KWin15DrmCommitThreadC4EPNS6_6DrmGpuERK7QStringEUlvE_JEEEPS4_OT_DpOT0_EUlDpOT_E_EEEEvE17_M_complete_asyncEv (libkwin.so.6 + 0x6d3e0b)
                #8  0x00007f77aa8e81b7 _ZN19QThreadCreateThread3runEv (libQt6Core.so.6 + 0x2e81b7)
                #9  0x00007f77aa98e939 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38e939)
                #10 0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #11 0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3523:
                #0  0x00007f77a9f14d90 ppoll (libc.so.6 + 0x114d90)
                #1  0x00007f77a98663a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                #2  0x00007f77a9866b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                #3  0x00007f77aaad5dd3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4d5dd3)
                #4  0x00007f77aa7c2d2b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c2d2b)
                #5  0x00007f77aa8e7b25 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e7b25)
                #6  0x00007f77aa98e939 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38e939)
                #7  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #8  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3546:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3547:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3548:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3549:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e99f89 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99f89)
                #2  0x00007f77a0812c09 cnd_wait (libgallium-25.1.4.so + 0x612c09)
                #3  0x00007f77a07db18b util_queue_thread_func (libgallium-25.1.4.so + 0x5db18b)
                #4  0x00007f77a0812b38 impl_thrd_routine (libgallium-25.1.4.so + 0x612b38)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3550:
                #0  0x00007f77a9f14d90 ppoll (libc.so.6 + 0x114d90)
                #1  0x00007f77a98663a8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x653a8)
                #2  0x00007f77a9866b4f g_main_context_iteration (libglib-2.0.so.0 + 0x65b4f)
                #3  0x00007f77aaad5dd3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4d5dd3)
                #4  0x00007f77aa7c2d2b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c2d2b)
                #5  0x00007f77aa8e7b25 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e7b25)
                #6  0x00007f77aa98e939 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38e939)
                #7  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #8  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                
                Stack trace of thread 3560:
                #0  0x00007f77a9e97249 __futex_abstimed_wait_common (libc.so.6 + 0x97249)
                #1  0x00007f77a9e9a302 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a302)
                #2  0x00007f77aa99cca1 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x39cca1)
                #3  0x00007f77aa99989d _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39989d)
                #4  0x00007f77aa98e939 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38e939)
                #5  0x00007f77a9e9af08 start_thread (libc.so.6 + 0x9af08)
                #6  0x00007f77a9f230ac __clone3 (libc.so.6 + 0x1230ac)
                ELF object binary architecture: AMD x86-64


```
