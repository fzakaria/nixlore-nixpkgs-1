From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pulseaudio: using `lib.mkForce true` on `hardware.pulseaudio.enable` brakes modules system (but its deprecated)
Date: Tue, 03 Jun 2025 09:08:13 +0000
Message-ID: <413505.c2934267008@nixpkgs.nixlore.dev>
In-Reply-To: <413505@nixpkgs.nixlore.dev>
References: <413505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413505#issuecomment-2934267008
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I have the following in my nix config:
> 
>  hardware.pulseaudio.enable

It was renamed to `services.pulseaudio.enable`. So this issue is a duplicate of https://github.com/NixOS/nixpkgs/issues/369491.
