From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etl: init at 20.38.6
Date: Thu, 24 Oct 2024 07:22:09 +0000
Message-ID: <270670.rc1814411122@nixpkgs.nixlore.dev>
In-Reply-To: <270670.patch.d80e69c4fc80@nixpkgs.nixlore.dev>
References: <270670@nixpkgs.nixlore.dev> <270670.patch.d80e69c4fc80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270670#discussion_r1814411122
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etl/package.nix b/pkgs/by-name/et/etl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, meson
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "etl";
> +  version = "20.38.6";

```suggestion
  version = "20.39.4";
```
New version released by now
