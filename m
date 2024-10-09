From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Wed, 09 Oct 2024 21:49:05 +0000
Message-ID: <340874.c2403491561@nixpkgs.nixlore.dev>
In-Reply-To: <340874@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2403491561
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But does it enable the service? I tried to do the same thing with user services from my config and it didn't seem so. Maybe `systemd.user.services.waybar.enable = true` is needed?

It should get started by graphical-session.target, and that target is supposed to be started by your compositor.
