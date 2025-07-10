From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: winetricks GUI does not open
Date: Thu, 10 Jul 2025 06:05:36 +0000
Message-ID: <423767.c3055723653@nixpkgs.nixlore.dev>
In-Reply-To: <423767@nixpkgs.nixlore.dev>
References: <423767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423767#issuecomment-3055723653
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
(zenity:374256): Gtk-WARNING **: 12:34:59.077: Could not load a pixbuf from /org/gtk/libgtk/icons/16x16/status/image-missing.png.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /org/gtk/libgtk/icons/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)

Aborted (core dumped)

Unknown arg Bail
```
Does the `Gtk:ERROR` log message show up when the winetricks GUI *does* come up (with umu disabled)?  I want to try ruling this out as a red-herring error.

I can get the winetricks GUI to come up without disabling umu, but I think it's using KDialog, since I'm on Plasma.
