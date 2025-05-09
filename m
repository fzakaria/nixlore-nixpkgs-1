From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Fri, 09 May 2025 07:51:50 +0000
Message-ID: <403591.c2865523046@nixpkgs.nixlore.dev>
In-Reply-To: <403591@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#issuecomment-2865523046
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that ding extensions is not working, though it is enabled successfully.
```
 5월 09 16:43:22 acrux .gnome-shell-wr[65960]: Adw-DING enabled.
 5월 09 16:43:22 acrux .gnome-shell-wr[65960]: com.desktop.dingextension DBus Name Acquired
 5월 09 16:43:22 acrux .gnome-shell-wr[65960]: Adw-DING: (gjs:96012): GLib-GObject-CRITICAL **: 16:43:22.652: cannot register existing type 'GCancellable'
 5월 09 16:43:22 acrux .gnome-shell-wr[65960]: Adw-DING: (gjs:96012): GLib-GObject-CRITICAL **: 16:43:22.652: cannot add private field to invalid (non-instantiatable) type '<invalid>'
 5월 09 16:43:22 acrux .gnome-shell-wr[65960]: Adw-DING: (gjs:96012): GLib-CRITICAL **: 16:43:22.652: g_once_init_leave_pointer: assertion 'result != 0' failed
```
I have no idea about this
