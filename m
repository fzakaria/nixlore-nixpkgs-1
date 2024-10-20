From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] envision-unwrapped: 0-unstable-2024-09-28 -> 0-unstable-2024-10-20; envision: update dependency list and extraInstallCommands
Date: Sun, 20 Oct 2024 16:29:27 +0000
Message-ID: <349917.rc1807885698@nixpkgs.nixlore.dev>
In-Reply-To: <349917.rc1807744601@nixpkgs.nixlore.dev>
References: <349917@nixpkgs.nixlore.dev> <349917.rc1807744601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349917#discussion_r1807885698
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
> @@ -31,23 +31,19 @@
> [...]
>  
>    cargoDeps = rustPlatform.importCargoLock {
>      lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "libmonado-rs-0.1.0" = "sha256-xztevBUaYBm5G3A0ZTb+3GV3g1IAU3SzfSS5BBqfp1Y=";
> -      "openxr-0.18.0" = "sha256-ktkbhmExstkNJDYM/HYOwAwv3acex7P9SP0KMAOKhQk=";
> -    };
>    };

~~Good call.~~

Never mind, `importCargoLock` requires `lockFile`.
