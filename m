From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: substitute path in all desktop files and dbus service files
Date: Fri, 03 May 2024 07:56:23 +0000
Message-ID: <308725.c2092496473@nixpkgs.nixlore.dev>
In-Reply-To: <308725@nixpkgs.nixlore.dev>
References: <308725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308725#issuecomment-2092496473
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why the desktop file uses an absolute path (see #308324) in the first place. As for the dbus service I'm admittedly not experienced enough with that to comment.

Not sure why either. But these absolute paths are set by the upstream. 

https://github.com/fcitx/fcitx5/blob/5.1.9/data/org.fcitx.Fcitx5.desktop.in.in

https://github.com/fcitx/fcitx5/blob/5.1.9/src/modules/dbus/org.fcitx.Fcitx5.service.in
