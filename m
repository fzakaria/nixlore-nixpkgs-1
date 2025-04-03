From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-disk: fix missing libstdc++.so.6
Date: Thu, 03 Apr 2025 14:50:56 +0000
Message-ID: <391887.c2776057110@nixpkgs.nixlore.dev>
In-Reply-To: <391887@nixpkgs.nixlore.dev>
References: <391887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887#issuecomment-2776057110
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > brooo why im not able to format this
> > 
> > 
> > Hey bro. Are you using `nixfmt-rfc-style` ?
> 
> i used nix-shell -p nixpkgs-fmt --run "nixpkgs-fmt pkgs/by-name/ya/yandex-disk/package.nix" the formatting error appears after i resolve the merge conflict

This is `nixfmt-rfc-style`. That's probably the reason.
