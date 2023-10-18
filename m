From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evscript: unstable-2022-11-20 -> 0.1.0
Date: Wed, 18 Oct 2023 08:14:59 +0000
Message-ID: <261776.rc1363447178@nixpkgs.nixlore.dev>
In-Reply-To: <261776.patch.509aa857f8f9@nixpkgs.nixlore.dev>
References: <261776@nixpkgs.nixlore.dev> <261776.patch.509aa857f8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261776#discussion_r1363447178
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
> @@ -2,22 +2,17 @@
> [...]
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "evdev-0.10.1" = "sha256-iIzKhlA+7qg+nNwP82OIpoXVUEYU31iSEt1KJA3EewQ=";
> -    };
> -  };
> +  cargoLock.lockFile = ./Cargo.lock;

If there are no git dependencies, we don't commit the Cargo.lock in Nixpkgs atm.
