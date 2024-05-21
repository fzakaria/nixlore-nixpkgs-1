From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib-python-cffi: init at 5.0.0.2, physac: init at 2.5-unstable-2024-05-21, raygui: init at 4.0-unstable-2024-05-21
Date: Tue, 21 May 2024 05:44:37 +0000
Message-ID: <313278.rc1607660791@nixpkgs.nixlore.dev>
In-Reply-To: <313278.patch.f192a3fe9590@nixpkgs.nixlore.dev>
References: <313278@nixpkgs.nixlore.dev> <313278.patch.f192a3fe9590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313278#discussion_r1607660791
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/physac/package.nix b/pkgs/by-name/ph/physac/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  lib
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  name = "physac";
> +  version = "2.5-unstable-2024-05-21";

```suggestion
  version = "2.5-unstable-2023-12-11";
```
