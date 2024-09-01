From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 01 Sep 2024 10:45:51 +0000
Message-ID: <310474.c2323281787@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2323281787
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador  I use the same config but choose Gnome(XORG) when starting. No error reported.

```
install exception handler
sciter_new set gtk_layout_new
sciter_new set gtk_layout_new

(ToDesk:3856): Gtk-WARNING **: 18:41:17.124: Attempting to add a widget with type GtkLayout to a container of type GtkWindow, but the widget is already inside a container of type GtkWindow, please remove the widget from its existing container first.
sciter_new set gtk_layout_new

(ToDesk:3856): Gtk-WARNING **: 18:41:17.401: Attempting to add a widget with type GtkLayout to a container of type GtkWindow, but the widget is already inside a container of type GtkWindow, please remove the widget from its existing container first.
open Todesk_Printer failed!!! 
[debug]1[debug]3[debug]4[debug]6[debug]13sciter_new set gtk_layout_new
mkdir: cannot create directory ‘/tmp/fuse’: File exists
fusermount: failed to unmount /tmp/fuse: Operation not permitted
fusermount: mount failed: Operation not permitted
** Message: 18:41:19.051: Connecting to org.freedesktop.Tracker3.Miner.Files

(ToDesk:3856): GLib-GObject-CRITICAL **: 18:41:24.283: invalid cast from 'SciterPopup' to 'GtkWindow'

(ToDesk:3856): Gtk-CRITICAL **: 18:41:24.283: gtk_window_set_transient_for: assertion 'parent == NULL || GTK_IS_WINDOW (parent)' failed
[setting] functionRightToast = 
[setting]speed_limits :{"docTransferAdv":{"linkblue":"uc.todesk.com","bluebutton":"����רҵ��","greybutton":"��ʹ��","text":"��ǰ�ļ��������ޣ���ǰ���������Ĺ���רҵ��","trigger":1,"title":"�ļ���������","picture":"https://todeskcdnspeed.todesk.com/202208031416415e5502d2615208.png","linkgrey":""},"speedLimits_tryPro":{"speedLimitsCycle":[{"tcp":10,"docTransferLicode":10,"docTransfer":10,"days":7,"licode":5,"cycle":1},{"tcp":10,"docTransferLicode":10,"docTransfer":10,"days":7,"licode":5,"cycle":2},{"tcp":10,"docTransferLicode":20,"docTransfer":10,"days":30,"licode":5,"cycle":3}]},"speedLimits_basic":{"free":{"tcp":10,"docTransferLicode":10,"docTransfer":10,"licode":5},"pro":{"tcp":20,"docTransferLicode":20,"docTransfer":20,"licode":20},"tryProDays":7,"ultra":{"tcp":40,"docTransferLicode":40,"docTransfer":40,"licode":40}}}, size: 809
r^[q^[
(ToDesk:3856): GLib-GObject-CRITICAL **: 18:45:03.927: invalid cast from 'SciterPopup' to 'GtkWindow'

(ToDesk:3856): Gtk-CRITICAL **: 18:45:03.927: gtk_window_set_transient_for: assertion 'parent == NULL || GTK_IS_WINDOW (parent)' failed

```

Following error only reports on your device:

```

Error: View (View([object View])) has no method - SwitchTabNotify
        at @205@33
        at UiGoControl
        at
```

I'm afraid that it was caused by the wrong  X authorization. I can't reduce it anyway. The menu can be opened and chosen correctly.
