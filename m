From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Wed, 23 Apr 2025 16:09:38 +0000
Message-ID: <401003.rc2056407036@nixpkgs.nixlore.dev>
In-Reply-To: <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2056407036
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "snander";
> +  version = "1.7.8-unstable-2025-03-28";
> +
> +  src = fetchFromGitHub {
> +    owner = "Droid-MAX";
> +    repo = "SNANDer";
> +    rev = "5810c63";

I am not sure around the conventions on commit IDs, but I personally tend to use the full commit hash.

It’s probably not that import, because even if there were a collision, it would be caught by the mismatching source hash.
