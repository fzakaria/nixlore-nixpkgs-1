From: "fqidz" <fqidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfcgal: init at 1.5.2
Date: Wed, 04 Sep 2024 14:10:01 +0000
Message-ID: <338058.rc1743880324@nixpkgs.nixlore.dev>
In-Reply-To: <338058.rc1743138872@nixpkgs.nixlore.dev>
References: <338058@nixpkgs.nixlore.dev> <338058.rc1743138872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338058#discussion_r1743880324
X-GitHub-Login: fqidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfcgal/package.nix b/pkgs/by-name/sf/sfcgal/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sfcgal";
> +  version = "1.5.2";
> +
> +  src = fetchFromGitLab {
> +    owner = "sfcgal";
> +    repo = "SFCGAL";
> +    rev = "v${version}";

Thanks! I was wondering also, what is the difference between `version` and `finalAttrs.version`, and would it make sense to use that in this package?
