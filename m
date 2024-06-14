From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Fri, 14 Jun 2024 07:38:58 +0000
Message-ID: <319628.rc1639404871@nixpkgs.nixlore.dev>
In-Reply-To: <319628.rc1639175005@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.rc1639175005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1639404871
X-GitHub-Login: clebs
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

It does not on github website but the tag is there: https://github.com/create-dmg/create-dmg/tags
If you clone the repo and do `git checkout refs/tags/v1.2.2` it works.
