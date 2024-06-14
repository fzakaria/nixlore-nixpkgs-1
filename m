From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Fri, 14 Jun 2024 03:22:35 +0000
Message-ID: <319628.rc1639175005@nixpkgs.nixlore.dev>
In-Reply-To: <319628.patch.9345170f02a7@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.patch.9345170f02a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1639175005
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/create-dmg/package.nix b/pkgs/by-name/cr/create-dmg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "create-dmg";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "create-dmg";
> +    repo = "create-dmg";
> +    rev = "refs/tags/${finalAttrs.version}";

Strange. 

https://github.com/create-dmg/create-dmg/refs/tag/v1.2.2 points to nothing.
