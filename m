From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeFileSync "Options" not opening when language is set to anything other than english
Date: Sat, 16 Dec 2023 23:19:45 +0000
Message-ID: <271842.c1858984111@nixpkgs.nixlore.dev>
In-Reply-To: <271842@nixpkgs.nixlore.dev>
References: <271842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271842#issuecomment-1858984111
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have this issue. Here's what shows up in terminal when I try to open the "Options", or press any of the "configuration cogs" from the UI:

```
(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.220: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.220: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.220: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.220: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.220: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.223: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.223: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

(FreeFileSync:10366): Gtk-CRITICAL **: 15:17:08.223: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkSpinButton

```
