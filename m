From: "cbeauhilton" <cbeauhilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cursor: core dump on login attempt
Date: Fri, 15 Nov 2024 18:04:24 +0000
Message-ID: <356237.c2479631532@nixpkgs.nixlore.dev>
In-Reply-To: <356237@nixpkgs.nixlore.dev>
References: <356237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356237#issuecomment-2479631532
X-GitHub-Login: cbeauhilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  core dump details
```
Nov 15 11:49:57 nixos systemd-coredump[265349]: [🡕] Process 265277 (.epiphany-wrapp) of user 1000 dumped core.

                                                Module libxcb-keysyms.so.1 without build-id.
                                                Module librsvg-2.so.2 without build-id.
                                                Module libpixbufloader-svg.so without build-id.
                                                Module libhunspell-1.7.so.0 without build-id.
                                                Module enchant_hunspell.so without build-id.
                                                Module enchant_hspell.so without build-id.
                                                Module enchant_aspell.so without build-id.
                                                Module libnuspell.so.5 without build-id.
                                                Module enchant_nuspell.so without build-id.
                                                Module libdconfsettings.so without build-id.
                                                Module libkeyutils.so.1 without build-id.
                                                Module libkrb5support.so.0 without build-id.
                                                Module libcom_err.so.3 without build-id.
                                                Module libk5crypto.so.3 without build-id.
                                                Module libkrb5.so.3 without build-id.
                                                Module libpciaccess.so.0 without build-id.
                                                Module libncursesw.so.6 without build-id.
                                                Module libgssapi_krb5.so.2 without build-id.
                                                Module libssh2.so.1 without build-id.
                                                Module libxcb-dri2.so.0 without build-id.
                                                Module libdrm_intel.so.1 without build-id.
                                                Module libdrm_amdgpu.so.1 without build-id.
                                                Module libdrm_radeon.so.1 without build-id.
                                                Module libsensors.so.5 without build-id.
                                                Module libxshmfence.so.1 without build-id.
                                                Module libxcb-sync.so.1 without build-id.
                                                Module libxcb-xfixes.so.0 without build-id.
                                                Module libxcb-present.so.0 without build-id.
                                                Module libxcb-dri3.so.0 without build-id.
                                                Module libvmaf.so.3 without build-id.
                                                Module libGLdispatch.so.0 without build-id.
                                                Module libattr.so.1 without build-id.
                                                Module libyaml-0.so.2 without build-id.
                                                Module libxmlb.so.2 without build-id.
                                                Module libxcb-randr.so.0 without build-id.
                                                Module libgudev-1.0.so.0 without build-id.
                                                Module libevdev.so.2 without build-id.
                                                Module libaspell.so.15 without build-id.
                                                Module libaom.so.3 without build-id.
                                                Module libdav1d.so.7 without build-id.
                                                Module libyuv.so without build-id.
                                                Module libbrotlienc.so.1 without build-id.
                                                Module libjxl_cms.so.0.11 without build-id.
                                                Module libX11-xcb.so.1 without build-id.
                                                Module libGLX.so.0 without build-id.
                                                Module libEGL.so.1 without build-id.
                                                Module liborc-0.4.so.0 without build-id.
                                                Module libwoff2common.so.1.0.2 without build-id.
                                                Module libcap.so.2 without build-id.
                                                Module libsharpyuv.so.0 without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libidn2.so.0 without build-id.
                                                Module libunistring.so.5 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libdatrie.so.1 without build-id.
                                                Module libdeflate.so.0 without build-id.
                                                Module libLerc.so.4 without build-id.
                                                Module libexpat.so.1 without build-id.
                                                Module libgraphite2.so.3 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libzstd.so.1 without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module libacl.so.1 without build-id.
                                                Module libunwind.so.8 without build-id.
                                                Module libp11-kit.so.0 without build-id.
                                                Module libappstream.so.5 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libstdc++.so.6 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libseccomp.so.2 without build-id.
                                                Module libmanette-0.2.so.0 without build-id.
                                                Module libhyphen.so.0 without build-id.
                                                Module libtasn1.so.6 without build-id.
                                                Module libenchant-2.so.2 without build-id.
                                                Module libharfbuzz-icu.so.0 without build-id.
                                                Module libavif.so.16 without build-id.
                                                Module libjxl.so.0.11 without build-id.
                                                Module libwebp.so.7 without build-id.
                                                Module libwebpdemux.so.2 without build-id.
                                                Module libgsttranscoder-1.0.so.0 without build-id.
                                                Module libgpg-error.so.0 without build-id.
                                                Module libgcrypt.so.20 without build-id.
                                                Module libwoff2dec.so.1.0.2 without build-id.
                                                Module liblcms2.so.2 without build-id.
                                                Module libxslt.so.1 without build-id.
                                                Module libicuuc.so.74 without build-id.
                                                Module libbacktrace.so.0 without build-id.
                                                Module libicui18n.so.74 without build-id.
                                                Module libicudata.so.74 without build-id.
                                                Module libwebpmux.so.3 without build-id.
                                                Module libatomic.so.1 without build-id.
                                                Module libnghttp2.so.14 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libpsl.so.5 without build-id.
                                                Module libxcb-shm.so.0 without build-id.
                                                Module libxcb-render.so.0 without build-id.
                                                Module libxcb.so.1 without build-id.
                                                Module libXrender.so.1 without build-id.
                                                Module libfreetype.so.6 without build-id.
                                                Module libthai.so.0 without build-id.
                                                Module libnettle.so.8 without build-id.
                                                Module libhogweed.so.6 without build-id.
                                                Module libgmp.so.10 without build-id.
                                                Module libXinerama.so.1 without build-id.
                                                Module libXrandr.so.2 without build-id.
                                                Module libXfixes.so.3 without build-id.
                                                Module libXdamage.so.1 without build-id.
                                                Module libXcursor.so.1 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libxkbcommon.so.0 without build-id.
                                                Module libjpeg.so.62 without build-id.
                                                Module libtiff.so.6 without build-id.
                                                Module libpng16.so.16 without build-id.
                                                Module libvulkan.so.1 without build-id.
                                                Module libtinysparql-3.0.so.0 without build-id.
                                                Module libpangoft2-1.0.so.0 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libXi.so.6 without build-id.
                                                Module libgraphene-1.0.so.0 without build-id.
                                                Module libepoxy.so.0 without build-id.
                                                Module libfontconfig.so.1 without build-id.
                                                Module libfribidi.so.0 without build-id.
                                                Module libharfbuzz-subset.so.0 without build-id.
                                                Module libharfbuzz.so.0 without build-id.
                                                Module libpangocairo-1.0.so.0 without build-id.
                                                Module libpcre2-8.so.0 without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module libselinux.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module libarchive.so.13 without build-id.
                                                Module libgcr-4.so.4 without build-id.
                                                Module libgck-2.so.2 without build-id.
                                                Module libportal.so.1 without build-id.
                                                Module libportal-gtk4.so.1 without build-id.
                                                Module libjson-glib-1.0.so.0 without build-id.
                                                Module libpango-1.0.so.0 without build-id.
                                                Module libephysync.so without build-id.
                                                Module libephyautofill.so without build-id.
                                                Module libxml2.so.2 without build-id.
                                                Module libephymisc.so without build-id.
                                                Module libephymain.so without build-id.
                                                Module .epiphany-wrapped without build-id.
                                                Stack trace of thread 265277:
                                                #0  0x00007ffbbed1893a g_log_writer_default (libglib-2.0.so.0 + 0x6d93a)
                                                #1  0x00007ffbbed15ca9 g_log_structured_array (libglib-2.0.so.0 + 0x6aca9)
                                                #2  0x00007ffbbed168d3 g_log_structured_standard (libglib-2.0.so.0 + 0x6b8d3)
                                                #3  0x00007ffbbe4d90e7 gtk_widget_allocate (libgtk-4.so.1 + 0x2d90e7)
                                                #4  0x00007ffbbf248750 allocate_icon (libephymain.so + 0x69750)
                                                #5  0x00007ffbbf24887a ephy_location_entry_size_allocate (libephymain.so + 0x6987a)
                                                #6  0x00007ffbbe4d8e74 gtk_widget_allocate (libgtk-4.so.1 + 0x2d8e74)
                                                #7  0x00007ffbb6e5fcbf adw_clamp_layout_allocate (libadwaita-1.so.0 + 0x5fcbf)
                                                #8  0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #9  0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #10 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #11 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #12 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #13 0x00007ffbbe333931 gtk_center_layout_allocate (libgtk-4.so.1 + 0x133931)
                                                #14 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #15 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #16 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #17 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #18 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #19 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #20 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #21 0x00007ffbbe31f2ab gtk_box_layout_allocate (libgtk-4.so.1 + 0x11f2ab)
                                                #22 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #23 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #24 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #25 0x00007ffbbe4d8e74 gtk_widget_allocate (libgtk-4.so.1 + 0x2d8e74)
                                                #26 0x00007ffbb6eb31e3 adw_toolbar_view_size_allocate (libadwaita-1.so.0 + 0xb31e3)
                                                #27 0x00007ffbbe4d8e74 gtk_widget_allocate (libgtk-4.so.1 + 0x2d8e74)
                                                #28 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #29 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #30 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #31 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #32 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #33 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #34 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #35 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #36 0x00007ffbb6e87ed6 allocate_collapsed (libadwaita-1.so.0 + 0x87ed6)
                                                #37 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #38 0x00007ffbb6e580db allocate_child (libadwaita-1.so.0 + 0x580db)
                                                #39 0x00007ffbb6e58512 adw_breakpoint_bin_size_allocate (libadwaita-1.so.0 + 0x58512)
                                                #40 0x00007ffbbe4d8e74 gtk_widget_allocate (libgtk-4.so.1 + 0x2d8e74)
                                                #41 0x00007ffbbe2fd937 gtk_bin_layout_allocate (libgtk-4.so.1 + 0xfd937)
                                                #42 0x00007ffbbe4d8afa gtk_widget_allocate (libgtk-4.so.1 + 0x2d8afa)
                                                #43 0x00007ffbb6ebc91b adw_dialog_host_size_allocate (libadwaita-1.so.0 + 0xbc91b)
                                                #44 0x00007ffbbe4d8e74 gtk_widget_allocate (libgtk-4.so.1 + 0x2d8e74)
                                                #45 0x00007ffbbe4e3190 gtk_window_size_allocate (libgtk-4.so.1 + 0x2e3190)
                                                #46 0x00007ffbbe4d8e74 gtk_widget_allocate (libgtk-4.so.1 + 0x2d8e74)
                                                #47 0x00007ffbbe4ded9f gtk_window_native_layout (libgtk-4.so.1 + 0x2ded9f)
                                                #48 0x00007ffbbe4271c7 surface_layout_cb (libgtk-4.so.1 + 0x2271c7)
                                                #49 0x00007ffbbe66ddae _gdk_marshal_VOID__INT_INTv (libgtk-4.so.1 + 0x46ddae)
                                                #50 0x00007ffbbf14cfb1 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x17fb1)
                                                #51 0x00007ffbbf162b6c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2db6c)
                                                #52 0x00007ffbbf168542 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33542)
                                                #53 0x00007ffbbf1685ff g_signal_emit (libgobject-2.0.so.0 + 0x335ff)
                                                #54 0x00007ffbbf14cfb1 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x17fb1)
                                                #55 0x00007ffbbf162b6c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2db6c)
                                                #56 0x00007ffbbf168542 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33542)
                                                #57 0x00007ffbbf1685ff g_signal_emit (libgobject-2.0.so.0 + 0x335ff)
                                                #58 0x00007ffbbe6eda30 gdk_frame_clock_paint_idle (libgtk-4.so.1 + 0x4eda30)
                                                #59 0x00007ffbbed0e5e4 g_timeout_dispatch (libglib-2.0.so.0 + 0x635e4)
                                                #60 0x00007ffbbed0b571 g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x60571)
                                                #61 0x00007ffbbed0d6b0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x626b0)
                                                #62 0x00007ffbbed0de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
                                                #63 0x00007ffbbeef2b1d g_application_run (libgio-2.0.so.0 + 0xf2b1d)

                                                Stack trace of thread 265283:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
                                                #2  0x00007ffbbecd470b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2970b)
                                                #3  0x00007ffbbecd4bc7 g_async_queue_pop (libglib-2.0.so.0 + 0x29bc7)
                                                #4  0x00007ffbb703d403 fc_thread_func (libpangoft2-1.0.so.0 + 0xd403)
                                                #5  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265286:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265278:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
                                                #2  0x00007ffbbecd470b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2970b)
                                                #3  0x00007ffbbed3e1b2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x931b2)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265289:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265284:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265315:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265291:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265287:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265293:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3b1f5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x901f5)
                                                #2  0x00007ffbb89da36c _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x17da36c)
                                                #3  0x00007ffbb892bce4 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x172bce4)
                                                #4  0x00007ffbb7c0c9e4 _ZN3WTF9Condition18waitUntilUncheckedINS_4LockEEEbRT_RKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0xa0c9e4)
                                                #5  0x00007ffbb896f2f7 _ZN3WTF5sleepENS_7SecondsE (libjavascriptcoregtk-6.0.so.1 + 0x176f2f7)
                                                #6  0x00007ffbb9d3ad12 _ZN3WTF6Detail15CallableWrapperIZN6WebKit21MemoryPressureMonitor5startEvE3$_0vJEE4callEv (libwebkitgtk-6.0.so.4 + 0xd3ad12)
                                                #7  0x00007ffbb897184e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x177184e)
                                                #8  0x00007ffbb89d9b06 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x17d9b06)
                                                #9  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #10 0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265330:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265319:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265279:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
                                                #3  0x00007ffbbed0def1 glib_worker_main (libglib-2.0.so.0 + 0x62ef1)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265339:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265297:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                #3  0x00007ffbb89d59f9 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x17d59f9)
                                                #4  0x00007ffbb897184e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x177184e)
                                                #5  0x00007ffbb89d9b06 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x17d9b06)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265285:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265282:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3b1f5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x901f5)
                                                #2  0x00007ffbb8a27968 scavenger_thread_main (libjavascriptcoregtk-6.0.so.1 + 0x1827968)
                                                #3  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #4  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265288:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265280:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                #3  0x00007ffbbef331a6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1331a6)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265292:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265335:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265322:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffad265c2f9 cnd_wait (libvulkan_radeon.so + 0x25c2f9)
                                                #3  0x00007ffad2635e5b util_queue_thread_func (libvulkan_radeon.so + 0x235e5b)
                                                #4  0x00007ffad265c257 impl_thrd_routine (libvulkan_radeon.so + 0x25c257)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265298:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                #3  0x00007ffbb89d59f9 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x17d59f9)
                                                #4  0x00007ffbb897184e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x177184e)
                                                #5  0x00007ffbb89d9b06 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x17d9b06)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265328:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265331:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265333:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265281:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
                                                #3  0x00007ffba44b1d9d dconf_gdbus_worker_thread (libdconfsettings.so + 0xcd9d)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265323:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffad265c2f9 cnd_wait (libvulkan_radeon.so + 0x25c2f9)
                                                #3  0x00007ffad2635e5b util_queue_thread_func (libvulkan_radeon.so + 0x235e5b)
                                                #4  0x00007ffad265c257 impl_thrd_routine (libvulkan_radeon.so + 0x25c257)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265338:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265300:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265290:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffbae754169 cnd_wait (libgallium-24.2.5.so + 0x154169)
                                                #3  0x00007ffbae73209b util_queue_thread_func (libgallium-24.2.5.so + 0x13209b)
                                                #4  0x00007ffbae754097 impl_thrd_routine (libgallium-24.2.5.so + 0x154097)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265294:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                #3  0x00007ffbb89d59f9 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x17d59f9)
                                                #4  0x00007ffbb897184e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x177184e)
                                                #5  0x00007ffbb89d9b06 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x17d9b06)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265314:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
                                                #2  0x00007ffbbecd470b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2970b)
                                                #3  0x00007ffbbecd4bc7 g_async_queue_pop (libglib-2.0.so.0 + 0x29bc7)
                                                #4  0x00007ffbbf1c5899 run_history_service_thread (libephymisc.so + 0x2c899)
                                                #5  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265307:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                #3  0x00007ffbb89d59f9 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x17d59f9)
                                                #4  0x00007ffbb897184e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x177184e)
                                                #5  0x00007ffbb89d9b06 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x17d9b06)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265316:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265327:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265320:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265318:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265299:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                #3  0x00007ffbb89d59f9 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x17d59f9)
                                                #4  0x00007ffbb897184e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x177184e)
                                                #5  0x00007ffbb89d9b06 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x17d9b06)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265321:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffad265c2f9 cnd_wait (libvulkan_radeon.so + 0x25c2f9)
                                                #3  0x00007ffad2635e5b util_queue_thread_func (libvulkan_radeon.so + 0x235e5b)
                                                #4  0x00007ffad265c257 impl_thrd_routine (libvulkan_radeon.so + 0x25c257)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265306:
                                                #0  0x00007ffbbdfad6b6 ppoll (libc.so.6 + 0x1026b6)
                                                #1  0x00007ffbbed0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                #2  0x00007ffbbed0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                #3  0x00007ffbb89d59f9 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x17d59f9)
                                                #4  0x00007ffbb897184e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x177184e)
                                                #5  0x00007ffbb89d9b06 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x17d9b06)
                                                #6  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #7  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265324:
                                                #0  0x00007ffbbdf3837e __futex_abstimed_wait_common (libc.so.6 + 0x8d37e)
                                                #1  0x00007ffbbdf3aed0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fed0)
                                                #2  0x00007ffad265c2f9 cnd_wait (libvulkan_radeon.so + 0x25c2f9)
                                                #3  0x00007ffad2635e5b util_queue_thread_func (libvulkan_radeon.so + 0x235e5b)
                                                #4  0x00007ffad265c257 impl_thrd_routine (libvulkan_radeon.so + 0x25c257)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265337:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265332:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265334:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265317:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265329:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265325:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265326:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)

                                                Stack trace of thread 265336:
                                                #0  0x00007ffbbdfb913d syscall (libc.so.6 + 0x10e13d)
                                                #1  0x00007ffbbed3dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
                                                #2  0x00007ffbbecd46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
                                                #3  0x00007ffbbed3e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
                                                #4  0x00007ffbbed3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                #5  0x00007ffbbdf3bd02 start_thread (libc.so.6 + 0x90d02)
                                                #6  0x00007ffbbdfbb3ac __clone3 (libc.so.6 + 0x1103ac)
                                                ELF object binary architecture: AMD x86-64
Nov 15 11:49:57 nixos systemd[1]: systemd-coredump@11-265347-0.service: Deactivated successfully.
Nov 15 11:49:57 nixos systemd[1]: systemd-coredump@11-265347-0.service: Consumed 2.512s CPU time, 1.6G memory peak, 7M written to disk.
Nov 15 11:49:57 nixos /nix/store/5wsk95sx8r2yqvx1z5j1vcbsvz1fny1f-gdm-47.0/libexec/gdm-wayland-session[265151]: /usr/bin/xdg-open: line 896: 265277 Trace/breakpoint trap   (core dumped) /nix/store/sf6y4arqcm100rnnl3dhpg732i774zp6-coreutils-9.5/bin/env "$command" "$@"
```
