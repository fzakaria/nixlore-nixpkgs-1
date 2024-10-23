From: "lutzberger" <lutzberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] florist: init at 24.2
Date: Wed, 23 Oct 2024 04:56:01 +0000
Message-ID: <350193.rc1811838304@nixpkgs.nixlore.dev>
In-Reply-To: <350193.rc1809117585@nixpkgs.nixlore.dev>
References: <350193@nixpkgs.nixlore.dev> <350193.rc1809117585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350193#discussion_r1811838304
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/florist/package.nix b/pkgs/by-name/fl/florist/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "florist";
> +  version = "24.2";
> +  src = fetchFromGitHub {
> +    owner = "adacore";
> +    repo = "florist";
> +    rev = "refs/heads/${version}";

The repository has only one tag v20.2, which refers to an older unstable version. Branches are maintained instead, and the latest stable is 24.2. That was the reason, why I have used "heads".
