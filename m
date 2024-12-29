From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Sun, 29 Dec 2024 00:45:18 +0000
Message-ID: <365718.rc1899042404@nixpkgs.nixlore.dev>
In-Reply-To: <365718.rc1897844426@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev> <365718.rc1897844426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1899042404
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -169,14 +169,10 @@ goBuild {
>      ++ lib.optionals enableCuda cudaLibs
>      ++ lib.optionals stdenv.hostPlatform.isDarwin metalFrameworks;
>  
> -  patches = [
> -    # ollama's build script is unable to find hipcc
> -    ./rocm.patch
> -  ];
> -

It seemed like this patch was now unneeded... I could be wrong though.
