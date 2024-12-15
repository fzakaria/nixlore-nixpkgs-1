From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ironbar systemd support
Date: Sun, 15 Dec 2024 05:56:25 +0000
Message-ID: <311084.c2543460495@nixpkgs.nixlore.dev>
In-Reply-To: <311084@nixpkgs.nixlore.dev>
References: <311084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311084#issuecomment-2543460495
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have just had a look at the [Waybar module](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/programs/wayland/waybar.nix?rgh-link-date=2024-12-13T10%3A48%3A37Z) and that provides a `programs.waybar.enable` option which in turn provides/enables a systemd user service. That only depends on `graphical-user.target` which I think is sufficient. It will just need to be down to users to not enable the bar in environments where it's not supported.

Yeah that works too actually, I forgot that existed.
