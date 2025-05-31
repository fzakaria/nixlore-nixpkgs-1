From: "zukigay" <zukigay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Apppapersway: 1.004 -> 2.001
Date: Sat, 31 May 2025 16:40:51 +0000
Message-ID: <412641.rc2118047274@nixpkgs.nixlore.dev>
In-Reply-To: <412641.rc2117843814@nixpkgs.nixlore.dev>
References: <412641@nixpkgs.nixlore.dev> <412641.rc2117843814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412641#discussion_r2118047274
X-GitHub-Login: zukigay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1319,10 +1319,10 @@ with self;
>  
>    Apppapersway = buildPerlPackage rec {
>      pname = "App-papersway";
> -    version = "1.004";
> -    src = fetchurl {
> +    version = "2.001";
> +    src = pkgs.fetchurl {

opps I had a override in my nixos config and I copied the pkgs prefix from it by mistake my bad, I've fixed it now.
