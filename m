From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Mon, 18 Dec 2023 21:24:16 +0000
Message-ID: <274129.c1861687524@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-1861687524
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Updated the commit](https://github.com/4JX/nixpkgs/commit/3c9f285e2f01d23d3613926609ad0c161b31980a), currently at:
```
Dec 18 22:21:32 terra gnome-shell[3042]: Gtk4-DING: (gjs:10813): GLib-CRITICAL **: 22:21:32.719: g_once_init_leave: assertion 'result != 0' failed
Dec 18 22:21:32 terra gnome-shell[3042]: Gtk4-DING: (gjs:10813): GLib-GObject-CRITICAL **: 22:21:32.719: cannot add private field to invalid (non-instantiatable) type '<invalid>'
Dec 18 22:21:32 terra gnome-shell[3042]: Gtk4-DING: (gjs:10813): GLib-GObject-CRITICAL **: 22:21:32.719: cannot register existing type 'GCancellable'
Dec 18 22:21:32 terra gnome-shell[3042]: Gtk4-DING: (gjs:10813): GLib-GObject-CRITICAL **: 22:21:32.719: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
Dec 18 22:21:32 terra gnome-shell[3042]: Gtk4-DING: (gjs:10813): GLib-GObject-CRITICAL **: 22:21:32.719: g_param_spec_pool_insert: assertion 'pool != NULL' failed
Dec 18 22:21:32 terra gnome-shell[3042]: Gtk4-DING: (gjs:10813): GLib-GObject-CRITICAL **: 22:21:32.719: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
```
Which escapes my realm of knowledge. Might be related to my QT/GTK hacked together setup but that's just speculation on my part.
