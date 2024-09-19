From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Thu, 19 Sep 2024 13:22:26 +0000
Message-ID: <341147.c2360974564@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2360974564
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried with adding extra pkgs from above, same error: related to GL
```console
(my_app:9861): Gtk-WARNING **: 18:48:03.893: Theme directory apps@2x/22 of theme WhiteSur has no size field
(my_app:9861): Gtk-WARNING **: 18:48:03.893: Theme directory apps@2x/32 of theme WhiteSur has no size field
(my_app:9861): Gtk-WARNING **: 18:48:03.893: Theme directory preferences@2x/22 of theme WhiteSur has no size field
(my_app:9861): Gdk-CRITICAL **: 18:48:03.930: gdk_gl_context_make_current: assertion 'GDK_IS_GL_CONTEXT (context)' failed
** (my_app:9861): WARNING **: 18:48:03.930: Failed to initialize GLArea: No GL implementation is available
** (my_app:9861): CRITICAL **: 18:48:11.806: void fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion 'FL_IS_KEYBOARD_MANAGER(self)' failed
```
