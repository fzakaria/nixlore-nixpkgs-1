From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phraze: init at 0.3.11
Date: Mon, 01 Jul 2024 18:14:08 +0000
Message-ID: <323762.rc1661390174@nixpkgs.nixlore.dev>
In-Reply-To: <323762.rc1660968611@nixpkgs.nixlore.dev>
References: <323762@nixpkgs.nixlore.dev> <323762.rc1660968611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323762#discussion_r1661390174
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phraze/package.nix b/pkgs/by-name/ph/phraze/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "phraze";
> +  version = "0.3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "sts10";
> +    repo = "phraze";
> +    rev = "c88511d6f267076d8724c93d2067ac349957a0d0";

@AndersonTorres  Fixed. Somewhere in the docs it mentions a full commit hash being "best", but the tag does make the most sense.
