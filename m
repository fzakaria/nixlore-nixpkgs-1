From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Fri, 27 Jun 2025 14:36:07 +0000
Message-ID: <417968.rc2172186028@nixpkgs.nixlore.dev>
In-Reply-To: <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev> <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#discussion_r2172186028
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -1,36 +1,26 @@
> [...]
> -    hash = "sha256-Op5ueVkzZTiJ1zeBGVi8oeLcfSzXMYfk5zEg4OGyA5g=";
> -  };
> -
> -  build-system = [ maturin ];
> -
> -  nativeBuildInputs = with rustPlatform; [
> -    cargoSetupHook
> -    maturinBuildHook

It may not install some python files needed somewhere. idk
