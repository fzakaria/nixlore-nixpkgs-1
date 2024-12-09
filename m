From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 01:58:15 +0000
Message-ID: <362907.rc1875170726@nixpkgs.nixlore.dev>
In-Reply-To: <362907.rc1875120303@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.rc1875120303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875170726
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nixosTests,
> +  nodejs,
> +}:
> +let
> +  pname = "immich-public-proxy";
> +  version = "1.5.3+unstable=2024-12-02";

Thanks, I didn't think to check that file. I was grepping around at existing packages and picked an outdated example to follow.
