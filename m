From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkg whitesur-gtk-theme doesnt work with most apps
Date: Mon, 23 Dec 2024 11:31:18 +0000
Message-ID: <366254.c2559514153@nixpkgs.nixlore.dev>
In-Reply-To: <366254@nixpkgs.nixlore.dev>
References: <366254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366254#issuecomment-2559514153
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> '/nix/store/76r1s6q1dyb3ha6csar2841x0lhh9szz-dbus-1.drv': error: expected string 'D' no matter what im on gnome btw

Sounds like a corrupted nix-store. Try repairing nix-store, then garbage collect then repair again.
