From: "17314642" <17314642@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Thu, 18 Apr 2024 13:48:58 +0000
Message-ID: <274129.c2063913677@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-2063913677
X-GitHub-Login: 17314642
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4JX

Hi, I am using this extension from unstable channel and it's version is currently 73, but it still doesn't work for me. What can I try to do to fix it?
```
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: gtk4-DING enabled.
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: com.desktop.dingextension DBus Name Acquired
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: Gtk4-DING: (gjs:12464): GLib-GObject-CRITICAL **: 16:45:43.272: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: Gtk4-DING: (gjs:12464): GLib-GObject-CRITICAL **: 16:45:43.272: g_param_spec_pool_insert: assertion 'pool != NULL' failed
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: Gtk4-DING: (gjs:12464): GLib-GObject-CRITICAL **: 16:45:43.272: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: Gtk4-DING: (gjs:12464): GLib-GObject-CRITICAL **: 16:45:43.272: cannot register existing type 'GCancellable'
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: Gtk4-DING: (gjs:12464): GLib-GObject-CRITICAL **: 16:45:43.272: cannot add private field to invalid (non-instantiatable) type '<invalid>'
Apr 18 16:45:43 ms-7d48 .gnome-shell-wr[7951]: Gtk4-DING: (gjs:12464): GLib-CRITICAL **: 16:45:43.272: g_once_init_leave: assertion 'result != 0' failed
```
