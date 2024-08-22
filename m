From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.15.0 -> 5.16.0
Date: Thu, 22 Aug 2024 09:00:40 +0000
Message-ID: <333713.c2304145068@nixpkgs.nixlore.dev>
In-Reply-To: <333713@nixpkgs.nixlore.dev>
References: <333713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333713#issuecomment-2304145068
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps just me, but could someone see if you get
> 
> ```
> (tidal-hifi:1020013): Gtk-WARNING **: 01:58:28.103: Could not load a pixbuf from icon theme.
> This may indicate that pixbuf loaders or the mime database could not be found.
> ```

Yeah I can confirm this is happening to me as well.
```
(tidal-hifi:319142): Gtk-WARNING **: 01:59:47.158: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
[319142:0822/015947.225611:ERROR:object_proxy.cc(577)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[319142:0822/015947.225637:ERROR:select_file_dialog_linux_portal.cc(285)] Failed to read portal version property
```
