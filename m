From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-ez80: init at 0-unstable-2023-12-13
Date: Mon, 28 Apr 2025 06:33:05 +0000
Message-ID: <356022.rc2062972738@nixpkgs.nixlore.dev>
In-Reply-To: <356022.patch.496cc5a6d05e@nixpkgs.nixlore.dev>
References: <356022@nixpkgs.nixlore.dev> <356022.patch.496cc5a6d05e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356022#discussion_r2062972738
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llvm-ez80/package.nix b/pkgs/by-name/ll/llvm-ez80/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  cmake,
> +  python3,
> +  lib,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "llvm-ez80";
> +  version = "0-unstable";

```suggestion
  version = "0-unstable-2023-12-13";
```
