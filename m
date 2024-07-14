From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lz4json: init at 2-unstable-2019-12-29
Date: Sun, 14 Jul 2024 11:36:57 +0000
Message-ID: <327009.rc1677115708@nixpkgs.nixlore.dev>
In-Reply-To: <327009.r2176634139@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev> <327009.r2176634139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009#discussion_r1677115708
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lz4json/default.nix b/pkgs/misc/lz4json/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +let
> +  name = "lz4json";
> +  version = "c44c51005c505de2636cc1e59cde764490de7632";
> +  sha256 = "sha256-rLjJ7qy7Tx0htW1VxrfCCqVbC6jNCr9H2vdDAfosxCA=";
> +in
> +(stdenv.mkDerivation {
> +
> +  name="${name}";

```suggestion
  pname = "lz4json";
  version = "2-unstable-2019-12-29";
```
