From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Thu, 26 Dec 2024 10:52:12 +0000
Message-ID: <365718.rc1897844426@nixpkgs.nixlore.dev>
In-Reply-To: <365718.patch.be7b92e97dac@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev> <365718.patch.be7b92e97dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1897844426
X-GitHub-Login: abysssol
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

Why was this removed?
