From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at 1.2
Date: Thu, 15 May 2025 11:55:25 +0000
Message-ID: <406301.c2883555712@nixpkgs.nixlore.dev>
In-Reply-To: <406301@nixpkgs.nixlore.dev>
References: <406301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406301#issuecomment-2883555712
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(re.sonny.Eloquent:460246): re.sonny.Eloquent-CRITICAL **: 19:54:11.636: GLib.SpawnError: Failed to spawn child process “java” (No such file or directory)
startLanguageTool@resource:///re/sonny/Eloquent/languagetool.js:24:39
Application/<@resource:///re/sonny/Eloquent/application.js:42:5
_init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
  

(re.sonny.Eloquent:460246): re.sonny.Eloquent-CRITICAL **: 19:54:11.638: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.Background”
_promisify/proto[asyncFunc]/</<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:453:45
_init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
### Promise created here: ###
Application@resource:///re/sonny/Eloquent/application.js:17:10
main@resource:///re/sonny/Eloquent/main.js:25:23
@file:///nix/store/d4yq1yzavfhba17nirlmvdpziw78h2i2-eloquent-1.2/bin/.re.sonny.Eloquent-wrapped:21:25
  

(re.sonny.Eloquent:460246): Gdk-CRITICAL **: 19:54:11.638: gdk_wayland_toplevel_real_unexport_handle: assertion 'handle != NULL' failed

(re.sonny.Eloquent:460246): re.sonny.Eloquent-CRITICAL **: 19:54:11.639: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Background” on object at path /org/freedesktop/portal/desktop
_promisify/proto[asyncFunc]/</<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:453:45
_init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
### Promise created here: ###
Application/</<@resource:///re/sonny/Eloquent/application.js:32:36
Application/<@resource:///re/sonny/Eloquent/application.js:34:7
_init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
```
Stuck at "Waiting for LanguageTool"
