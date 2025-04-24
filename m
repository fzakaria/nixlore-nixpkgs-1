From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.merkuro: calendar segfaults on launch
Date: Thu, 24 Apr 2025 02:22:29 +0000
Message-ID: <400230.c2826033072@nixpkgs.nixlore.dev>
In-Reply-To: <400230@nixpkgs.nixlore.dev>
References: <400230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400230#issuecomment-2826033072
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Core dump information
```
           PID: 195222 (.merkuro-calend)
           UID: 1000 (awilliams)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2025-04-23 19:06:29 PDT (1min 12s ago)
  Command Line: merkuro-calendar
    Executable: /nix/store/nnjhhfmanb79p6jh4klh2irm7ay3qcv0-merkuro-24.12.3/bin/.merkuro-calendar-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-graphical.slice/app-Hyprland-wezterm-412a68b7.scope
          Unit: user@1000.service
     User Unit: app-Hyprland-wezterm-412a68b7.scope
         Slice: user-1000.slice
     Owner UID: 1000 (awilliams)
       Boot ID: b3b73111e6d54fe1a19597da3d6eeba5
    Machine ID: 2f336d7ddc6b4286bd8f59ada454bcb8
      Hostname: hyperion
       Storage: /var/lib/systemd/coredump/core.\x2emerkuro-calend.1000.b3b73111e6d54fe1a19597da3d6eeba5.195222.1745460389000000.zst (present)
  Size on Disk: 13.8M
       Message: Process 195222 (.merkuro-calend) of user 1000 dumped core.
                
                Module libQt6Pdf.so.6 without build-id.
                Module libqpdf.so without build-id.
                Module libkvantum.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libasyncns.so.0 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libcjson.so.1 without build-id.
                Module libmbedcrypto.so.16 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libnuma.so.1 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libsoxr.so.0 without build-id.
                Module libunistring.so.5 without build-id.
                Module libogg.so.0 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libOpenCL.so.1 without build-id.
                Module libvdpau.so.1 without build-id.
                Module libva-drm.so.2 without build-id.
                Module libssh.so.4 without build-id.
                Module libsrt.so.1.5 without build-id.
                Module librist.so.4 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libbluray.so.2 without build-id.
                Module libopenmpt.so.0 without build-id.
                Module libva.so.2 without build-id.
                Module libxvidcore.so.4 without build-id.
                Module libx265.so.215 without build-id.
                Module libx264.so.164 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libtheoradec.so.1 without build-id.
                Module libtheoraenc.so.1 without build-id.
                Module libSvtAv1Enc.so.2 without build-id.
                Module libspeex.so.1 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libaom.so.3 without build-id.
                Module libzvbi.so.0 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libcelt0.so.2 without build-id.
                Module libvpx.so.9 without build-id.
                Module libswresample.so.5 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libselinux.so.1 without build-id.
                Module libgcrypt.so.20 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libxkbfile.so.1 without build-id.
                Module libtiff.so.6 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libxslt.so.1 without build-id.
                Module libxml2.so.2 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libminizip.so.1 without build-id.
                Module libsnappy.so.1 without build-id.
                Module libpulse.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libpci.so.3 without build-id.
                Module libXi.so.6 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebp.so.7 without build-id.
                Module libdrm.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXtst.so.6 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libavutil.so.59 without build-id.
                Module libavformat.so.61 without build-id.
                Module libavcodec.so.61 without build-id.
                Module libevent-2.1.so.7 without build-id.
                Module libopus.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libnspr4.so without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libsmime3.so without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libatomic.so.1 without build-id.
                Module libduktape.so.207 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libZXing.so.3 without build-id.
                Module libdmtx.so.0 without build-id.
                Module libqrencode.so.4 without build-id.
                Module liblber.so.2 without build-id.
                Module libldap.so.2 without build-id.
                Module libxapian.so.30 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libQt6WebEngineCore.so.6 without build-id.
                Module libQt6WebEngineWidgets.so.6 without build-id.
                Module libgomp.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libcap.so.2 without build-id.
                Module liblzma.so.5 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libgpg-error.so.0 without build-id.
                Module libsasl2.so.3 without build-id.
                Module libqt6keychain.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libz.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libvulkan.so without build-id.
                Module libicalvcal.so.3 without build-id.
                Module libicalss.so.3 without build-id.
                Module libical.so.3 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libassuan.so.9 without build-id.
                Module libgpgme.so.11 without build-id.
                Module libgpgmepp.so.6 without build-id.
                Module libqgpgmeqt6.so.15 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Stack trace of thread 195222:
                #0  0x00007f918dbdd924 _ZNK11QMetaObject12methodOffsetEv (libQt6Core.so.6 + 0x1c2924)
                #1  0x00007f918dbde3c8 _ZNK11QMetaObject6methodEi (libQt6Core.so.6 + 0x1c33c8)
                #2  0x00007f918e70ca40 _ZN11QQmlPrivateL17callQObjectMethodEPN3QV415ExecutionEngineEPNS0_6LookupEP7QObjectPPvi (libQt6Qml.so.6 + 0x32da40)
                #3  0x00007f9191072361 _ZNK21QmlCacheGeneratedCode53_qt_qml_org_kde_merkuro_components_NativeEditMenu_qml17aotBuiltFunctionsMUlPKN11QQmlPrivate18AOTCompiledContextEPPvE_clES5_S7_ (libMerkuroComponents.so.6 + 0x1b361)
                #4  0x00007f918e6db83f _ZN3QV413coerceAndCallI21AOTCompiledMetaMethodZNS_4Moth3VME4execEPNS_19MetaTypesStackFrameEPNS_15ExecutionEngineEEUlPPviE_EEvS7_PKT_S9_PK9QMetaTypeiT0_ (libQt6Qml.so.6 + 0x2fc83f)
                #5  0x00007f918e6e2508 _ZN3QV44Moth3VME4execEPNS_19MetaTypesStackFrameEPNS_15ExecutionEngineE (libQt6Qml.so.6 + 0x303508)
                #6  0x00007f918e60d522 _ZN3QV48Function4callEP7QObjectPPvPK9QMetaTypeiPNS_16ExecutionContextE (libQt6Qml.so.6 + 0x22e522)
                #7  0x00007f918e7972b8 _ZN24QQmlJavaScriptExpression8evaluateEPPvPK9QMetaTypei (libQt6Qml.so.6 + 0x3b82b8)
                #8  0x00007f918e72b803 _ZN25QQmlBoundSignalExpression8evaluateEPPv (libQt6Qml.so.6 + 0x34c803)
                #9  0x00007f918e72c140 _Z24QQmlBoundSignal_callbackP20QQmlNotifierEndpointPPv (libQt6Qml.so.6 + 0x34d140)
                #10 0x00007f918e7c7df5 _ZN12QQmlNotifier10emitNotifyEP20QQmlNotifierEndpointPPv (libQt6Qml.so.6 + 0x3e8df5)
                #11 0x00007f918dc37185 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x21c185)
                #12 0x00007f918e7cb44f _ZN17QQmlObjectCreator8finalizeER26QQmlInstantiationInterrupt (libQt6Qml.so.6 + 0x3ec44f)
                #13 0x00007f918e791d3c _ZN20QQmlIncubatorPrivate8incubateER26QQmlInstantiationInterrupt (libQt6Qml.so.6 + 0x3b2d3c)
                #14 0x00007f918e792b14 _ZN17QQmlEnginePrivate8incubateER13QQmlIncubatorRK14QQmlRefPointerI15QQmlContextDataE (libQt6Qml.so.6 + 0x3b3b14)
                #15 0x00007f918e73ec38 _ZN13QQmlComponent6createER13QQmlIncubatorP11QQmlContextS3_ (libQt6Qml.so.6 + 0x35fc38)
                #16 0x00007f918fa295cf _ZN19QQuickLoaderPrivate15_q_sourceLoadedEv (libQt6Quick.so.6 + 0x2565cf)
                #17 0x00007f918e7cad84 _ZN17QQmlObjectCreator8finalizeER26QQmlInstantiationInterrupt (libQt6Qml.so.6 + 0x3ebd84)
                #18 0x00007f918e73e69a _ZN20QQmlComponentPrivate8completeEP17QQmlEnginePrivatePNS_17ConstructionStateE (libQt6Qml.so.6 + 0x35f69a)
                #19 0x00007f918e745363 _ZN20QQmlComponentPrivate14completeCreateEv (libQt6Qml.so.6 + 0x366363)
                #20 0x00007f918e745f93 _ZN20QQmlComponentPrivate20createWithPropertiesEP7QObjectRK4QMapI7QString8QVariantEP11QQmlContextNS_14CreateBehaviorEb (libQt6Qml.so.6 + 0x366f93)
                #21 0x00007f918e74630b _ZN13QQmlComponent6createEP11QQmlContext (libQt6Qml.so.6 + 0x36730b)
                #22 0x00007f918e71bb3b _ZN28QQmlApplicationEnginePrivate10finishLoadEP13QQmlComponent (libQt6Qml.so.6 + 0x33cb3b)
                #23 0x00007f918e71c197 _ZN21QQmlApplicationEngine4loadERK4QUrl (libQt6Qml.so.6 + 0x33d197)
                #24 0x0000000000407a57 main (/nix/store/nnjhhfmanb79p6jh4klh2irm7ay3qcv0-merkuro-24.12.3/bin/.merkuro-calendar-wrapped + 0x7a57)
                #25 0x00007f918d4b347e __libc_start_call_main (libc.so.6 + 0x2a47e)
                #26 0x00007f918d4b3539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                #27 0x0000000000407f85 _start (/nix/store/nnjhhfmanb79p6jh4klh2irm7ay3qcv0-merkuro-24.12.3/bin/.merkuro-calendar-wrapped + 0x7f85)
                
                Stack trace of thread 195226:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195224:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f918ddab4cb _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3904cb)
                #3  0x00007f91875eb4cb _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8e4cb)
                #4  0x00007f918dd9d3b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195227:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195223:
                #0  0x00007f918d596e0e ppoll (libc.so.6 + 0x10de0e)
                #1  0x00007f918b8c437b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6337b)
                #2  0x00007f918b8c4abc g_main_context_iteration (libglib-2.0.so.0 + 0x63abc)
                #3  0x00007f918dede9a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
                #4  0x00007f918dbdbbeb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
                #5  0x00007f918dcfb710 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e0710)
                #6  0x00007f918e124cde _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x41cde)
                #7  0x00007f918dd9d3b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #8  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #9  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195225:
                #0  0x00007f918d59680f __poll (libc.so.6 + 0x10d80f)
                #1  0x00007f91875eb523 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8e523)
                #2  0x00007f918dd9d3b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #3  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #4  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195229:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195230:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195231:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195232:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195236:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195234:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195237:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195228:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195251:
                #0  0x00007f918d596e0e ppoll (libc.so.6 + 0x10de0e)
                #1  0x00007f918b8c437b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6337b)
                #2  0x00007f918b8c4abc g_main_context_iteration (libglib-2.0.so.0 + 0x63abc)
                #3  0x00007f918dede9a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
                #4  0x00007f918dbdbbeb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
                #5  0x00007f918dcfb710 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e0710)
                #6  0x00007f918dd9d3b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #7  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #8  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195248:
                #0  0x00007f918d596e0e ppoll (libc.so.6 + 0x10de0e)
                #1  0x00007f918b8c437b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6337b)
                #2  0x00007f918b8c4abc g_main_context_iteration (libglib-2.0.so.0 + 0x63abc)
                #3  0x00007f918dede9a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
                #4  0x00007f918dbdbbeb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
                #5  0x00007f918dcfb710 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e0710)
                #6  0x00007f918dd9d3b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #7  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #8  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195235:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195239:
                #0  0x00007f918d596e0e ppoll (libc.so.6 + 0x10de0e)
                #1  0x00007f918b8c437b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6337b)
                #2  0x00007f918b8c4abc g_main_context_iteration (libglib-2.0.so.0 + 0x63abc)
                #3  0x00007f918dede9a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
                #4  0x00007f918dbdbbeb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
                #5  0x00007f918dcfb710 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e0710)
                #6  0x00007f918dd9d3b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #7  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #8  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195238:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 195233:
                #0  0x00007f918d51d38e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                #1  0x00007f918d520010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                #2  0x00007f915daa8e39 cnd_wait (libgallium-25.0.4.so + 0x5d2e39)
                #3  0x00007f915da72deb util_queue_thread_func (libgallium-25.0.4.so + 0x59cdeb)
                #4  0x00007f915daa8d67 impl_thrd_routine (libgallium-25.0.4.so + 0x5d2d67)
                #5  0x00007f918d520e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f918d5a4dbc __clone3 (libc.so.6 + 0x11bdbc)
                ELF object binary architecture: AMD x86-64
```
Here's a link to the coredump itself: https://files.catbox.moe/dk8afr.zst
