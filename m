From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byedpi: init at 0.13.1
Date: Wed, 21 Aug 2024 20:03:06 +0000
Message-ID: <336363.rc1725691436@nixpkgs.nixlore.dev>
In-Reply-To: <336363.rc1725533461@nixpkgs.nixlore.dev>
References: <336363@nixpkgs.nixlore.dev> <336363.rc1725533461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336363#discussion_r1725691436
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "byedpi";
> +  version = "0.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "hufrea";
> +    repo = "byedpi";
> +    rev = "refs/tags/v${finalAttrs.version}";

I checked some PRs and packages - some uses "v{version}", some "refs/tags/v{version}". If the long version is used, then there are some reasons for this (i.e. explicitness)? I couldn't find any recommendations about it.
