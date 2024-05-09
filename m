From: "sylvi-3" <sylvi-3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Thu, 09 May 2024 17:18:24 +0000
Message-ID: <310227.c2103081948@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2103081948
X-GitHub-Login: sylvi-3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex
> Could you provide the startup log when running vesktop from a terminal

This is what it looks like when I run the `vesktop` command:
```
❯ vesktop

(electron:20410): Gtk-WARNING **: 13:16:08.048: Theme parsing error: gtk.css:7763:16: 'border-spacing' is not a valid property name
[20410:0509/131608.094073:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[20410:0509/131608.094087:ERROR:select_file_dialog_linux_portal.cc(286)] Failed to read portal version property
Error occurred in handler for 'VencordGetUpdates': Error: No handler registered for 'VencordGetUpdates'
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:78494)
    at WebContents.emit (node:events:514:28)
```
I'm on Hyprland, if that helps.
