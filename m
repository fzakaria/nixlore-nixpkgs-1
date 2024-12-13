From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ironbar systemd support
Date: Fri, 13 Dec 2024 10:48:37 +0000
Message-ID: <311084.c2541160612@nixpkgs.nixlore.dev>
In-Reply-To: <311084@nixpkgs.nixlore.dev>
References: <311084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311084#issuecomment-2541160612
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just had a look at the [Waybar module](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/programs/wayland/waybar.nix) and that provides a `programs.waybar.enable` option which in turn provides/enables a systemd user service. That only depends on `graphical-user.target` which I think is sufficient. It will just need to be down to users to not enable the bar in environments where it's not supported.
