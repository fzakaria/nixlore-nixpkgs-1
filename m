From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Sat, 15 Jun 2024 05:24:25 +0000
Message-ID: <319628.rc1640768519@nixpkgs.nixlore.dev>
In-Reply-To: <319628.rc1639175005@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.rc1639175005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1640768519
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

Not sure what you mean, the b is there in the checkout.
Were you maybe commenting on my other response?
