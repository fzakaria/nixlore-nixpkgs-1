From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.11] merkuro-calendar segfaults
Date: Sun, 31 Dec 2023 08:57:25 +0000
Message-ID: <277742.c1872876126@nixpkgs.nixlore.dev>
In-Reply-To: <277742@nixpkgs.nixlore.dev>
References: <277742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277742#issuecomment-1872876126
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the paste:
```

Dez 30 20:41:05 takeshi systemd-coredump[555278]: [🡕] Process 555224 (.merkuro-calend) of user 1000 dumped core.
                                                  
                                                  Module libqjpeg.so without build-id.
                                                  Module libqico.so without build-id.
                                                  Module libqgif.so without build-id.
                                                  Module libqsvg.so without build-id.
                                                  Module libqpdf.so without build-id.
                                                  Module kimg_xcf.so without build-id.
                                                  Module kimg_tga.so without build-id.
                                                  Module kimg_rgb.so without build-id.
                                                  Module liblcms2.so.2 without build-id.
                                                  Module libraw.so.23 without build-id.
                                                  Module kimg_raw.so without build-id.
                                                  Module kimg_ras.so without build-id.
                                                  Module kimg_qoi.so without build-id.
                                                  Module kimg_psd.so without build-id.
                                                  Module kimg_pic.so without build-id.
                                                  Module kimg_pcx.so without build-id.
                                                  Module kimg_ora.so without build-id.
                                                  Module kimg_kra.so without build-id.
                                                  Module libjxl_threads.so.0.8 without build-id.
                                                  Module kimg_jxl.so without build-id.
                                                  Module librav1e.so.0 without build-id.
                                                  Module libde265.so.0 without build-id.
                                                  Module libheif.so.1 without build-id.
                                                  Module kimg_heif.so without build-id.
                                                  Module kimg_hdr.so without build-id.
                                                  Module libIexMath-2_5.so.25 without build-id.
                                                  Module libIlmThread-2_5.so.25 without build-id.
                                                  Module libImath-2_5.so.25 without build-id.
                                                  Module libIex-2_5.so.25 without build-id.
                                                  Module libHalf-2_5.so.25 without build-id.
                                                  Module libIlmImf-2_5.so.26 without build-id.
                                                  Module kimg_exr.so without build-id.
                                                  Module kimg_eps.so without build-id.
                                                  Module libbrotlienc.so.1 without build-id.
                                                  Module libyuv.so without build-id.
                                                  Module libjxl.so.0.8 without build-id.
                                                  Module libvmaf.so.1 without build-id.
                                                  Module libaom.so.3 without build-id.
                                                  Module libavif.so.16 without build-id.
                                                  Module kimg_avif.so without build-id.
                                                  Module kimg_ani.so without build-id.
                                                  Module org.kde.desktop.so without build-id.
                                                  Module libwidgetsplugin.so without build-id.
                                                  Module libmobileformplugin.so without build-id.
                                                  Module libqtlabsplatformplugin.so without build-id.
                                                  Module libdeclarative_positioning.so without build-id.
                                                  Module libqmlsettingsplugin.so without build-id.
                                                  Module libqmlfolderlistmodelplugin.so without build-id.
                                                  Module libdialogsprivateplugin.so without build-id.
                                                  Module libqtquickcontrolsplugin.so without build-id.
                                                  Module libcomponentsplugin.so without build-id.
                                                  Module libdelegatesplugin.so without build-id.
                                                  Module libcomponentslabsplugin.so without build-id.
                                                  Module libakonadi_quick_plugin.so without build-id.
                                                  Module libitemmodelsplugin.so without build-id.
                                                  Module liblabsmodelsplugin.so without build-id.
                                                  Module libQt5PositioningQuick.so.5 without build-id.
                                                  Module libQt5Location.so.5 without build-id.
                                                  Module libdeclarative_location.so without build-id.
                                                  Module libdialogplugin.so without build-id.
                                                  Module libqtgraphicaleffectsprivate.so without build-id.
                                                  Module libqmlplugin.so without build-id.
                                                  Module libsonnetquickplugin.so without build-id.
                                                  Module libqqc2desktopstyleplugin.so without build-id.
                                                  Module libwindowplugin.so without build-id.
                                                  Module libqtquicktemplates2plugin.so without build-id.
                                                  Module libmerkuro_contact_plugin.so without build-id.
                                                  Module libmerkuro_components_plugin.so without build-id.
                                                  Module libmerkuro_calendar_plugin.so without build-id.
                                                  Module libqtgraphicaleffectsplugin.so without build-id.
                                                  Module libmodelsplugin.so without build-id.
                                                  Module libqquicklayoutsplugin.so without build-id.
                                                  Module libqtquickcontrols2plugin.so without build-id.
                                                  Module libKirigamiPlugin.so without build-id.
                                                  Module libQt5QmlWorkerScript.so.5 without build-id.
                                                  Module libqtquick2plugin.so without build-id.
                                                  Module libKF5Style.so.5 without build-id.
                                                  Module libbreezecommon5.so.5 without build-id.
                                                  Module libKF5Kirigami2.so.5 without build-id.
                                                  Module breeze.so without build-id.
                                                  Module libpciaccess.so.0 without build-id.
                                                  Module libxml2.so.2 without build-id.
                                                  Module libncursesw.so.6 without build-id.
                                                  Module libdrm_intel.so.1 without build-id.
                                                  Module libdrm_nouveau.so.2 without build-id.
                                                  Module libdrm_amdgpu.so.1 without build-id.
                                                  Module libelf.so.0 without build-id.
                                                  Module libdrm_radeon.so.1 without build-id.
                                                  Module libsensors.so.5 without build-id.
                                                  Module libxcb-present.so.0 without build-id.
                                                  Module libxcb-dri3.so.0 without build-id.
                                                  Module libxshmfence.so.1 without build-id.
                                                  Module libXxf86vm.so.1 without build-id.
                                                  Module libxcb-dri2.so.0 without build-id.
                                                  Module libxcb-glx.so.0 without build-id.
                                                  Module libqxcb-glx-integration.so without build-id.
                                                  Module libcomposeplatforminputcontextplugin.so without build-id.
                                                  Module KDEPlasmaPlatformTheme.so without build-id.
                                                  Module libXcursor.so.1 without build-id.
                                                  Module libxcb-util.so.1 without build-id.
                                                  Module libxkbcommon-x11.so.0 without build-id.
                                                  Module libICE.so.6 without build-id.
                                                  Module libSM.so.6 without build-id.
                                                  Module libxcb-xinput.so.0 without build-id.
                                                  Module libxcb-xkb.so.1 without build-id.
                                                  Module libxcb-xinerama.so.0 without build-id.
                                                  Module libxcb-xfixes.so.0 without build-id.
                                                  Module libxcb-sync.so.1 without build-id.
                                                  Module libxcb-shape.so.0 without build-id.
                                                  Module libxcb-render.so.0 without build-id.
                                                  Module libxcb-render-util.so.0 without build-id.
                                                  Module libxcb-randr.so.0 without build-id.
                                                  Module libxcb-shm.so.0 without build-id.
                                                  Module libxcb-image.so.0 without build-id.
                                                  Module libxcb-icccm.so.4 without build-id.
                                                  Module libQt5XcbQpa.so.5 without build-id.
                                                  Module libqxcb.so without build-id.
                                                  Module libmpg123.so.0 without build-id.
                                                  Module libFLAC.so.12 without build-id.
                                                  Module libgomp.so.1 without build-id.
                                                  Module libasyncns.so.0 without build-id.
                                                  Module libsndfile.so.1 without build-id.
                                                  Module libgmp.so.10 without build-id.
                                                  Module libhogweed.so.6 without build-id.
                                                  Module libnettle.so.8 without build-id.
                                                  Module libtasn1.so.6 without build-id.
                                                  Module libunistring.so.5 without build-id.
                                                  Module libidn2.so.0 without build-id.
                                                  Module libp11-kit.so.0 without build-id.
                                                  Module libnuma.so.1 without build-id.
                                                  Module libogg.so.0 without build-id.
                                                  Module libsoxr.so.0 without build-id.
                                                  Module libpcre.so.1 without build-id.
                                                  Module libpulsecommon-16.1.so without build-id.
                                                  Module libsharpyuv.so.0 without build-id.
                                                  Module libXi.so.6 without build-id.
                                                  Module libdrm.so.2 without build-id.
                                                  Module libvdpau.so.1 without build-id.
                                                  Module libva-drm.so.2 without build-id.
                                                  Module libssh.so.4 without build-id.
                                                  Module libsrt.so.1.5 without build-id.
                                                  Module libgnutls.so.30 without build-id.
                                                  Module libva.so.2 without build-id.
                                                  Module libxvidcore.so.4 without build-id.
                                                  Module libx265.so.199 without build-id.
                                                  Module libx264.so.163 without build-id.
                                                  Module libvorbisenc.so.2 without build-id.
                                                  Module libvorbis.so.0 without build-id.
                                                  Module libtheoradec.so.1 without build-id.
                                                  Module libtheoraenc.so.1 without build-id.
                                                  Module libSvtAv1Enc.so.1 without build-id.
                                                  Module libspeex.so.1 without build-id.
                                                  Module libmp3lame.so.0 without build-id.
                                                  Module libdav1d.so.6 without build-id.
                                                  Module libswresample.so.3 without build-id.
                                                  Module libpulse-mainloop-glib.so.0 without build-id.
                                                  Module libZXing.so.3 without build-id.
                                                  Module libdmtx.so.0 without build-id.
                                                  Module libqrencode.so.4 without build-id.
                                                  Module libbrotlicommon.so.1 without build-id.
                                                  Module libselinux.so.1 without build-id.
                                                  Module libgcrypt.so.20 without build-id.
                                                  Module libminizip.so.1 without build-id.
                                                  Module libsnappy.so.1 without build-id.
                                                  Module libpulse.so.0 without build-id.
                                                  Module libasound.so.2 without build-id.
                                                  Module libpci.so.3 without build-id.
                                                  Module libX11-xcb.so.1 without build-id.
                                                  Module libharfbuzz-subset.so.0 without build-id.
                                                  Module libexpat.so.1 without build-id.
                                                  Module libwebpdemux.so.2 without build-id.
                                                  Module libwebpmux.so.3 without build-id.
                                                  Module libwebp.so.7 without build-id.
                                                  Module libXtst.so.6 without build-id.
                                                  Module libXrandr.so.2 without build-id.
                                                  Module libXrender.so.1 without build-id.
                                                  Module libXdamage.so.1 without build-id.
                                                  Module libXcomposite.so.1 without build-id.
                                                  Module libvpx.so.8 without build-id.
                                                  Module libavutil.so.56 without build-id.
                                                  Module libavformat.so.58 without build-id.
                                                  Module libavcodec.so.58 without build-id.
                                                  Module libopus.so.0 without build-id.
                                                  Module libjpeg.so.62 without build-id.
                                                  Module libevent-2.1.so.7 without build-id.
                                                  Module libnspr4.so without build-id.
                                                  Module libplc4.so without build-id.
                                                  Module libplds4.so without build-id.
                                                  Module libnssutil3.so without build-id.
                                                  Module libnss3.so without build-id.
                                                  Module libsmime3.so without build-id.
                                                  Module libdbusmenu-qt5.so.2 without build-id.
                                                  Module libphonon4qt5.so.4 without build-id.
                                                  Module libKF5Prison.so.5 without build-id.
                                                  Module libKF5TextWidgets.so.5 without build-id.
                                                  Module libbrotlidec.so.1 without build-id.
                                                  Module libffi.so.8 without build-id.
                                                  Module libxkbcommon.so.0 without build-id.
                                                  Module libfontconfig.so.1 without build-id.
                                                  Module libxapian.so.30 without build-id.
                                                  Module liblber.so.2 without build-id.
                                                  Module libldap.so.2 without build-id.
                                                  Module libKF5KCMUtilsCore.so.5 without build-id.
                                                  Module libKF5Declarative.so.5 without build-id.
                                                  Module libKF5QuickAddons.so.5 without build-id.
                                                  Module libQt5QuickWidgets.so.5 without build-id.
                                                  Module libbz2.so.1 without build-id.
                                                  Module libQt5Positioning.so.5 without build-id.
                                                  Module libQt5WebChannel.so.5 without build-id.
                                                  Module libQt5WebEngineWidgets.so.5 without build-id.
                                                  Module libKF5Notifications.so.5 without build-id.
                                                  Module libqca-qt5.so.2 without build-id.
                                                  Module libKPim5ContactEditor.so.5 without build-id.
                                                  Module libKPim5Gravatar.so.5 without build-id.
                                                  Module libKPim5Mbox.so.5 without build-id.
                                                  Module libKPim5WebEngineViewer.so.5 without build-id.
                                                  Module libpcre2-8.so.0 without build-id.
                                                  Module libgraphite2.so.3 without build-id.
                                                  Module libfreetype.so.6 without build-id.
                                                  Module libsystemd.so.0 without build-id.
                                                  Module libcap.so.2 without build-id.
                                                  Module libkeyutils.so.1 without build-id.
                                                  Module libkrb5support.so.0 without build-id.
                                                  Module libcom_err.so.3 without build-id.
                                                  Module libk5crypto.so.3 without build-id.
                                                  Module libkrb5.so.3 without build-id.
                                                  Module libQt5WaylandClient.so.5 without build-id.
                                                  Module libKF5Syndication.so.5 without build-id.
                                                  Module libKF5Package.so.5 without build-id.
                                                  Module liblzma.so.5 without build-id.
                                                  Module libXdmcp.so.6 without build-id.
                                                  Module libXau.so.6 without build-id.
                                                  Module libattr.so.1 without build-id.
                                                  Module libacl.so.1 without build-id.
                                                  Module libgpg-error.so.0 without build-id.
                                                  Module libKF5SyntaxHighlighting.so.5 without build-id.
                                                  Module libKF5TextAddonsWidgets.so.1 without build-id.
                                                  Module libKF5Purpose.so.5 without build-id.
                                                  Module libKF5PurposeWidgets.so.5 without build-id.
                                                  Module libsasl2.so.3 without build-id.
                                                  Module libKPim5AkonadiSearchPIM.so.5 without build-id.
                                                  Module libKPim5Ldap.so.5 without build-id.
                                                  Module libKF5KCMUtils.so.5 without build-id.
                                                  Module libqt5keychain.so.1 without build-id.
                                                  Module libKF5Archive.so.5 without build-id.
                                                  Module libKF5Solid.so.5 without build-id.
                                                  Module libKF5SonnetCore.so.5 without build-id.
                                                  Module libKF5SonnetUi.so.5 without build-id.
                                                  Module libKPim5MimeTreeParser.so.5 without build-id.
                                                  Module libKF5Bookmarks.so.5 without build-id.
                                                  Module libKPim5TemplateParser.so.5 without build-id.
                                                  Module libKPim5MessageViewer.so.5 without build-id.
                                                  Module libGLdispatch.so.0 without build-id.
                                                  Module libXext.so.6 without build-id.
                                                  Module libGLX.so.0 without build-id.
                                                  Module libzstd.so.1 without build-id.
                                                  Module libpcre2-16.so.0 without build-id.
                                                  Module libicudata.so.73 without build-id.
                                                  Module libicuuc.so.73 without build-id.
                                                  Module libicui18n.so.73 without build-id.
                                                  Module libharfbuzz.so.0 without build-id.
                                                  Module libpng16.so.16 without build-id.
                                                  Module libdbus-1.so.3 without build-id.
                                                  Module libudev.so.1 without build-id.
                                                  Module libgssapi_krb5.so.2 without build-id.
                                                  Module libz.so.1 without build-id.
                                                  Module libicalvcal.so.3 without build-id.
                                                  Module libicalss.so.3 without build-id.
                                                  Module libical.so.3 without build-id.
                                                  Module libKF5GuiAddons.so.5 without build-id.
                                                  Module libKF5ItemViews.so.5 without build-id.
                                                  Module libQt5PrintSupport.so.5 without build-id.
                                                  Module libKF5GlobalAccel.so.5 without build-id.
                                                  Module libKF5Attica.so.5 without build-id.
                                                  Module libKF5NewStuffCore.so.5 without build-id.
                                                  Module libKF5NewStuff.so.5 without build-id.
                                                  Module libKF5NewStuffWidgets.so.5 without build-id.
                                                  Module libKF5Crash.so.5 without build-id.
                                                  Module libQt5Sql.so.5 without build-id.
                                                  Module libKPim5AkonadiPrivate.so.5 without build-id.
                                                  Module libKF5IconThemes.so.5 without build-id.
                                                  Module libKF5I18nLocaleData.so.5 without build-id.
                                                  Module libKF5Completion.so.5 without build-id.
                                                  Module libQt5X11Extras.so.5 without build-id.
                                                  Module libxcb-keysyms.so.1 without build-id.
                                                  Module libXfixes.so.3 without build-id.
                                                  Module libxcb.so.1 without build-id.
                                                  Module libKF5Service.so.5 without build-id.
                                                  Module libQt5Concurrent.so.5 without build-id.
                                                  Module libKF5JobWidgets.so.5 without build-id.
                                                  Module libassuan.so.0 without build-id.
                                                  Module libgpgme.so.11 without build-id.
                                                  Module libgpgmepp.so.6 without build-id.
                                                  Module libqgpgme.so.15 without build-id.
                                                  Module libKPim5TextEdit.so.5 without build-id.
                                                  Module libKPim5Libkleo.so.5 without build-id.
                                                  Module libKPim5Mime.so.5 without build-id.
                                                  Module libKPim5Libkdepim.so.5 without build-id.
                                                  Module libKF5TextAutoCorrectionCore.so.1 without build-id.
                                                  Module libKF5TextAutoCorrectionWidgets.so.1 without build-id.
                                                  Module libKPim5PimCommon.so.5 without build-id.
                                                  Module libKPim5MessageCore.so.5 without build-id.
                                                  Module libKPim5IdentityManagementWidgets.so.5 without build-id.
                                                  Module libKPim5IMAP.so.5 without build-id.
                                                  Module libKPim5PimCommonAkonadi.so.5 without build-id.
                                                  Module libKPim5MailTransport.so.5 without build-id.
                                                  Module libKPim5AkonadiMime.so.5 without build-id.
                                                  Module libKPim5MessageComposer.so.5 without build-id.
                                                  Module libGL.so.1 without build-id.
                                                  Module libQt5QuickTemplates2.so.5 without build-id.
                                                  Module libgcc_s.so.1 without build-id.
                                                  Module libstdc++.so.6 without build-id.
                                                  Module libQt5Core.so.5 without build-id.
                                                  Module libQt5Gui.so.5 without build-id.
                                                  Module libQt5Widgets.so.5 without build-id.
                                                  Module libKF5WidgetsAddons.so.5 without build-id.
                                                  Module libQt5Svg.so.5 without build-id.
                                                  Module libQt5DBus.so.5 without build-id.
                                                  Module libKF5CoreAddons.so.5 without build-id.
                                                  Module libKF5AuthCore.so.5 without build-id.
                                                  Module libKF5Auth.so.5 without build-id.
                                                  Module libKF5Codecs.so.5 without build-id.
                                                  Module libKF5ConfigCore.so.5 without build-id.
                                                  Module libQt5Xml.so.5 without build-id.
                                                  Module libKF5ConfigGui.so.5 without build-id.
                                                  Module libKF5I18n.so.5 without build-id.
                                                  Module libKF5ConfigWidgets.so.5 without build-id.
                                                  Module libQt5Network.so.5 without build-id.
                                                  Module libQt5Qml.so.5 without build-id.
                                                  Module libGrantlee_Templates.so.5 without build-id.
                                                  Module libKPim5IdentityManagement.so.5 without build-id.
                                                  Module libKF5CalendarCore.so.5 without build-id.
                                                  Module libKPim5CalendarUtils.so.5 without build-id.
                                                  Module libKF5XmlGui.so.5 without build-id.
                                                  Module libKF5ItemModels.so.5 without build-id.
                                                  Module libKF5Contacts.so.5 without build-id.
                                                  Module libKPim5GrantleeTheme.so.5 without build-id.
                                                  Module libKF5DBusAddons.so.5 without build-id.
                                                  Module libKPim5AkonadiCore.so.5 without build-id.
                                                  Module libKPim5AkonadiWidgets.so.5 without build-id.
                                                  Module libKPim5AkonadiContact.so.5 without build-id.
                                                  Module libX11.so.6 without build-id.
                                                  Module libKF5WindowSystem.so.5 without build-id.
                                                  Module libKPim5AkonadiCalendar.so.5 without build-id.
                                                  Module libQt5QmlModels.so.5 without build-id.
                                                  Module libQt5Quick.so.5 without build-id.
                                                  Module libQt5QuickControls2.so.5 without build-id.
                                                  Module .merkuro-calendar-wrapped without build-id.
                                                  Stack trace of thread 555224:
                                                  #0  0x00007fddecd3a302 _ZN3QV44Heap13InternalClass12asProtoClassEv (libQt5Qml.so.5 + 0x13a302)
                                                  #1  0x00007fddecd73aac _ZN3QV44Heap6Object14setUsedAsProtoEv (libQt5Qml.so.5 + 0x173aac)
                                                  #2  0x00007fddecd3af02 _ZN3QV44Heap13InternalClass19changePrototypeImplEPNS0_6ObjectE (libQt5Qml.so.5 + 0x13af02)
                                                  #3  0x00007fddecef4d62 _ZN3QV420QQmlValueTypeWrapper6createEPNS_15ExecutionEngineEP7QObjectiPK11QMetaObjecti (libQt5Qml.so.5 + 0x2f4d62)
                                                  #4  0x00007fddecda667c _ZL12loadPropertyPN3QV415ExecutionEngineEP7QObjectRK16QQmlPropertyData (libQt5Qml.so.5 + 0x1a667c)
                                                  #5  0x00007fddecda7198 _ZN3QV414QObjectWrapper14getQmlPropertyEPNS_15ExecutionEngineEP15QQmlContextDataP7QObjectPNS_6StringENS0_12RevisionModeEPbPP16QQmlPropertyData (libQt5Qml.so.5 + 0x1a7198)
                                                  #6  0x00007fddecefa332 _ZN3QV415QQmlTypeWrapper10virtualGetEPKNS_7ManagedENS_11PropertyKeyEPKNS_5ValueEPb (libQt5Qml.so.5 + 0x2fa332)
                                                  #7  0x00007fddecd34b2d _ZN3QV46Lookup14getterFallbackEPS0_PNS_15ExecutionEngineERKNS_5ValueE (libQt5Qml.so.5 + 0x134b2d)
                                                  #8  0x00007fdd97b5fee1 n/a (n/a + 0x0)
                                                  #9  0x00007fddecdcb0e0 _ZN3QV44Moth3VME4execEPNS_13CppStackFrameEPNS_15ExecutionEngineE (libQt5Qml.so.5 + 0x1cb0e0)
                                                  #10 0x00007fddecd5df5e _ZN3QV48Function4callEPKNS_5ValueES3_iPKNS_16ExecutionContextE (libQt5Qml.so.5 + 0x15df5e)
                                                  #11 0x00007fddecee743d _ZN24QQmlJavaScriptExpression8evaluateEPN3QV48CallDataEPb (libQt5Qml.so.5 + 0x2e743d)
                                                  #12 0x00007fddeceed64b _ZN11QQmlBinding8evaluateEPb (libQt5Qml.so.5 + 0x2ed64b)
                                                  #13 0x00007fddecef18f3 _ZN21QQmlNonbindingBinding8doUpdateERKN24QQmlJavaScriptExpression13DeleteWatcherE6QFlagsIN16QQmlPropertyData9WriteFlagEERN3QV45ScopeE (libQt5Qml.so.5 + 0x2f18f3)
                                                  #14 0x00007fddeceef434 _ZN11QQmlBinding6updateE6QFlagsIN16QQmlPropertyData9WriteFlagEE (libQt5Qml.so.5 + 0x2ef434)
                                                  #15 0x00007fddececc4c5 _ZN12QQmlNotifier10emitNotifyEP20QQmlNotifierEndpointPPv (libQt5Qml.so.5 + 0x2cc4c5)
                                                  #16 0x00007fddeb30205d _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x30205d)
                                                  #17 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #18 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #19 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #20 0x00007fddeaef37c9 _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e7c9)
                                                  #21 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #22 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #23 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #24 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #25 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #26 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #27 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #28 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #29 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #30 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #31 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #32 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #33 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #34 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #35 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #36 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #37 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #38 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #39 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #40 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #41 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #42 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #43 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #44 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #45 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #46 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #47 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #48 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #49 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #50 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #51 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #52 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #53 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #54 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #55 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #56 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #57 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #58 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #59 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #60 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  #61 0x00007fddeaef5572 _ZN12QQuickAction14checkedChangedEb (libQt5QuickTemplates2.so.5 + 0x90572)
                                                  #62 0x00007fddeaef371a _ZN20QQuickAbstractButton10setCheckedEb (libQt5QuickTemplates2.so.5 + 0x8e71a)
                                                  #63 0x00007fddeb302315 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x302315)
                                                  
                                                  Stack trace of thread 555234:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555231:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555226:
                                                  #0  0x00007fddeab17d8f __poll (libc.so.6 + 0xffd8f)
                                                  #1  0x00007fdde8b14f97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                                                  #2  0x00007fdde8b155cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                                                  #3  0x00007fddeb322bf6 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x322bf6)
                                                  #4  0x00007fddeb2c9a53 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9a53)
                                                  #5  0x00007fddeb0d46b7 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd46b7)
                                                  #6  0x00007fddec898777 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x19777)
                                                  #7  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #8  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #9  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555273:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555228:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555227:
                                                  #0  0x00007fddeab17d8f __poll (libc.so.6 + 0xffd8f)
                                                  #1  0x00007fdde9ed2d52 _xcb_conn_wait (libxcb.so.1 + 0xdd52)
                                                  #2  0x00007fdde9ed50ba xcb_wait_for_event (libxcb.so.1 + 0x100ba)
                                                  #3  0x00007fddd7120110 _ZN14QXcbEventQueue3runEv (libQt5XcbQpa.so.5 + 0x6a110)
                                                  #4  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555270:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa276c pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8a76c)
                                                  #2  0x00007fddeb0db54c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb54c)
                                                  #3  0x00007fddeb0d9315 _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xd9315)
                                                  #4  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555250:
                                                  #0  0x00007fddeab17d8f __poll (libc.so.6 + 0xffd8f)
                                                  #1  0x00007fdde8b14f97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                                                  #2  0x00007fdde8b155cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                                                  #3  0x00007fddeb322bf6 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x322bf6)
                                                  #4  0x00007fddeb2c9a53 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9a53)
                                                  #5  0x00007fddeb0d46b7 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd46b7)
                                                  #6  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #7  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #8  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555274:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddeb0db5bb _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb5bb)
                                                  #3  0x00007fddede11bc5 _ZN15QSGRenderThread27processEventsAndWaitForMoreEv (libQt5Quick.so.5 + 0x211bc5)
                                                  #4  0x00007fddede14031 _ZN15QSGRenderThread3runEv (libQt5Quick.so.5 + 0x214031)
                                                  #5  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #6  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #7  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555236:
                                                  #0  0x00007fddeab17d8f __poll (libc.so.6 + 0xffd8f)
                                                  #1  0x00007fdde8b14f97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                                                  #2  0x00007fdde8b155cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                                                  #3  0x00007fddeb322bf6 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x322bf6)
                                                  #4  0x00007fddeb2c9a53 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9a53)
                                                  #5  0x00007fddeb0d46b7 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd46b7)
                                                  #6  0x00007fddecf2dbb5 _ZN17QQmlThreadPrivate3runEv (libQt5Qml.so.5 + 0x32dbb5)
                                                  #7  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #8  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #9  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555235:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)

                                                  
                                                  Stack trace of thread 555230:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555271:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa276c pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8a76c)
                                                  #2  0x00007fddeb0db54c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb54c)
                                                  #3  0x00007fddeb0d9315 _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xd9315)
                                                  #4  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555272:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555229:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555269:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa276c pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8a76c)
                                                  #2  0x00007fddeb0db54c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb54c)
                                                  #3  0x00007fddeb0d9315 _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xd9315)
                                                  #4  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555276:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555275:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                  #2  0x00007fddce10f289 cnd_wait (radeonsi_dri.so + 0x10f289)
                                                  #3  0x00007fddce0c334b util_queue_thread_func (radeonsi_dri.so + 0xc334b)
                                                  #4  0x00007fddce10f1c7 impl_thrd_routine (radeonsi_dri.so + 0x10f1c7)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  
                                                  Stack trace of thread 555268:
                                                  #0  0x00007fddeaa9fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                  #1  0x00007fddeaaa276c pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8a76c)
                                                  #2  0x00007fddeb0db54c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb54c)
                                                  #3  0x00007fddeb0d9315 _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xd9315)
                                                  #4  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #5  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #6  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  

                                                  Stack trace of thread 555254:
                                                  #0  0x00007fddeab17d8f __poll (libc.so.6 + 0xffd8f)
                                                  #1  0x00007fdde8b14f97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                                                  #2  0x00007fdde8b155cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                                                  #3  0x00007fddeb322bf6 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x322bf6)
                                                  #4  0x00007fddeb2c9a53 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9a53)
                                                  #5  0x00007fddeb0d46b7 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd46b7)
                                                  #6  0x00007fddeb0d5a8c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd5a8c)
                                                  #7  0x00007fddeaaa3084 start_thread (libc.so.6 + 0x8b084)
                                                  #8  0x00007fddeab2560c __clone3 (libc.so.6 + 0x10d60c)
                                                  ELF object binary architecture: AMD x86-64
```
