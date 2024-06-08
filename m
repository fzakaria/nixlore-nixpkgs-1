From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 1.4.0
Date: Sat, 08 Jun 2024 13:05:39 +0000
Message-ID: <317006.rc1632041320@nixpkgs.nixlore.dev>
In-Reply-To: <317006.rc1627933446@nixpkgs.nixlore.dev>
References: <317006@nixpkgs.nixlore.dev> <317006.rc1627933446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317006#discussion_r1632041320
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glrnvim/package.nix b/pkgs/by-name/gl/glrnvim/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "glrnvim";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "beeender";
> +    repo = pname;

done
