From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wyoming/faster-whisper: pass device config to executable
Date: Sun, 29 Oct 2023 23:44:45 +0000
Message-ID: <264214.rc1375549636@nixpkgs.nixlore.dev>
In-Reply-To: <264214.rc1375527949@nixpkgs.nixlore.dev>
References: <264214@nixpkgs.nixlore.dev> <264214.rc1375527949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264214#discussion_r1375549636
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ctranslate2/default.nix b/pkgs/development/libraries/ctranslate2/default.nix
> @@ -49,6 +53,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals withMkl [
>      mkl
> +  ] ++ lib.optionals withCUDA [
> +    cudatoolkit

Thanks, updated.
