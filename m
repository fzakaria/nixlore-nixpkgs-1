From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.3 -> 10.10.5
Date: Sun, 26 Jan 2025 15:11:30 +0000
Message-ID: <377002.c2614463189@nixpkgs.nixlore.dev>
In-Reply-To: <377002@nixpkgs.nixlore.dev>
References: <377002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377002#issuecomment-2614463189
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed `jellyfin-media-player` still works with these changes.

I think [this change](https://github.com/NixOS/nixpkgs/blob/64c650487fb3e5c92e48a4e3e1c0e782a84ce66a/pkgs/by-name/je/jellyfin-web/package.nix#L19) technically keeps the update script for `jellyfin` from running without modification, as the assertion fails evaluation before the script can finish, unless I missed something. cc: @khaneliman
