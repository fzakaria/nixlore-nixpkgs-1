From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Thu, 29 Feb 2024 09:49:39 +0000
Message-ID: <287805.rc1507299660@nixpkgs.nixlore.dev>
In-Reply-To: <287805.rc1507274892@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev> <287805.rc1507274892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#discussion_r1507299660
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4776,6 +4776,10 @@ with pkgs;
>  
>    slurp = callPackage ../tools/wayland/slurp { };
>  
> +  sway-unwrapped = callPackage ../by-name/sw/sway-unwrapped/package.nix {

The policy is actually to do it. https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
