From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Wed, 31 Jan 2024 12:14:28 +0000
Message-ID: <283768.rc1472739076@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1472720215@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1472720215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1472739076
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmaker-pro/package.nix b/pkgs/by-name/ne/netmaker-pro/package.nix
> @@ -0,0 +1 @@
> +{ netmaker }: netmaker.override { isPro = true; }

actually nevermind, I think I used it wrongly
