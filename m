From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Thu, 29 Feb 2024 09:31:15 +0000
Message-ID: <287805.rc1507274892@nixpkgs.nixlore.dev>
In-Reply-To: <287805.patch.36e51d7cbfc9@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev> <287805.patch.36e51d7cbfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#discussion_r1507274892
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4776,6 +4776,10 @@ with pkgs;
>  
>    slurp = callPackage ../tools/wayland/slurp { };
>  
> +  sway-unwrapped = callPackage ../by-name/sw/sway-unwrapped/package.nix {

Not sure if mixing the old approach and `pkgs/by-name` is a good idea.
