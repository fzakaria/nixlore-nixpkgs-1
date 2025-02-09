From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl_gamecontrollerdb: init at 0-unstable-2025-06-14
Date: Sun, 09 Feb 2025 20:40:24 +0000
Message-ID: <348358.rc1948234993@nixpkgs.nixlore.dev>
In-Reply-To: <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
References: <348358@nixpkgs.nixlore.dev> <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348358#discussion_r1948234993
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "sdl_gamecontrollerdb";
> +  version = "0-unstable-2024-11-05";

```suggestion
  version = "0-unstable-2025-02-05";
```
