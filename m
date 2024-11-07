From: "chr314" <chr314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications (gnome related possibly) don't work after update
Date: Thu, 07 Nov 2024 15:27:43 +0000
Message-ID: <353990.c2462526254@nixpkgs.nixlore.dev>
In-Reply-To: <353990@nixpkgs.nixlore.dev>
References: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990#issuecomment-2462526254
X-GitHub-Login: chr314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running on xorg

`$ nautilus`

```
** Message: 17:24:05.441: Connecting to org.freedesktop.Tracker3.Miner.Files

(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:05.518: Theme directory scalable/emotes of theme Cosmic has no size field


(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:05.518: Theme directory scalable/legacy of theme Cosmic has no size field


(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:05.518: Theme directory scalable/ui of theme Cosmic has no size field


(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:05.518: Theme directory scalable-up-to-32/status of theme Cosmic has no size field

Initializing Nextcloud-client-nautilus extension
Using python version sys.version_info(major=3, minor=12, micro=7, releaselevel='final', serial=0)
GSConnect: [Errno 2] No translation file found for domain: 'org.gnome.Shell.Extensions.GSConnect'

(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:06.286: Theme directory scalable/emotes of theme Cosmic has no size field


(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:06.286: Theme directory scalable/legacy of theme Cosmic has no size field


(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:06.286: Theme directory scalable/ui of theme Cosmic has no size field


(org.gnome.Nautilus:114532): Gtk-WARNING **: 17:24:06.286: Theme directory scalable-up-to-32/status of theme Cosmic has no size field

MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:763: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:794: FINISHME: support more multi-planar formats with DRM modifiers

(org.gnome.Nautilus:114532): Gdk-ERROR **: 17:24:06.490: The program 'org.gnome.Nautilus' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadMatch (invalid parameter attributes)'.
  (Details: serial 969 error_code 8 request_code 149 (unknown) minor_code 4)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
[1]    114532 trace trap (core dumped)  nautilus


```
