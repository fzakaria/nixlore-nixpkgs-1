From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byedpi: init at 0.13.1
Date: Thu, 12 Sep 2024 02:34:14 +0000
Message-ID: <336363.rc1756006397@nixpkgs.nixlore.dev>
In-Reply-To: <336363.rc1725533461@nixpkgs.nixlore.dev>
References: <336363@nixpkgs.nixlore.dev> <336363.rc1725533461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336363#discussion_r1756006397
X-GitHub-Login: Aleksanaa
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

To differentiate with branches. Although imo fetching a branch is a stupid idea
