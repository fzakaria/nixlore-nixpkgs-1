From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.38 -> 2.0
Date: Sat, 04 Nov 2023 17:57:37 +0000
Message-ID: <265362.c1793508252@nixpkgs.nixlore.dev>
In-Reply-To: <265362@nixpkgs.nixlore.dev>
References: <265362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265362#issuecomment-1793508252
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No test failures on arm or intel darwin here. The error sounds like it's just fussing about running in a headless environment.

Gave it a quick runtime test on aarch64 and the editor shows up, edits and saves just fine. Some theme warnings on init but that's about it:

```console
(geany:13195): Gtk-WARNING **: 02:54:35.983: Could not find the icon 'classviewer-class'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-class': Icon 'classviewer-class' not present in theme Adwaita

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-macro': Icon 'classviewer-macro' not present in theme Adwaita

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-member': Icon 'classviewer-member' not present in theme Adwaita

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-method': Icon 'classviewer-method' not present in theme Adwaita

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-namespace': Icon 'classviewer-namespace' not present in theme Adwaita

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-other': Icon 'classviewer-other' not present in theme Adwaita

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-struct': Icon 'classviewer-struct' not present in theme Adwaita

(geany:13195): Geany-WARNING **: 02:54:35.984: failed to load icon 'classviewer-var': Icon 'classviewer-var' not present in theme Adwaita
```
