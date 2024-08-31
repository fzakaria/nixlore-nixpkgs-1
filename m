From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing user service doesn't inherit system options
Date: Sat, 31 Aug 2024 13:57:24 +0000
Message-ID: <338480.c2322905049@nixpkgs.nixlore.dev>
In-Reply-To: <338480@nixpkgs.nixlore.dev>
References: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480#issuecomment-2322905049
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean the user service is "System-Wide" its not ~/.config/systemd.
Its /etc/systemd

All users can use the /etc/systemd/user/syncthing.service

The nixos module does allow configuring these user services. Right now I'm taking advantage of systemd.user.units.syncthing.text as a workaround.
