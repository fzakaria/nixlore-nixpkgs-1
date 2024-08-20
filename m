From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsd: 1.1.2 -> 1.1.3
Date: Tue, 20 Aug 2024 07:32:29 +0000
Message-ID: <335862.rc1722828542@nixpkgs.nixlore.dev>
In-Reply-To: <335862.patch.77e7f01746d4@nixpkgs.nixlore.dev>
References: <335862@nixpkgs.nixlore.dev> <335862.patch.77e7f01746d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335862#discussion_r1722828542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
> @@ -1,37 +1,32 @@
> [...]
> +  version = "1.1.3";
>  
>    src = fetchFromGitHub {
>      owner = "lsd-rs";
>      repo = "lsd";
>      rev = "v${version}";
> -    hash = "sha256-ZMaI0Q/xmYJHWvU4Tha+XVV55zKLukrqkROfBzu/JsQ=";
> +    hash = "sha256-olOoGBgNGP5NjKARU1TN0YW2cCsjkon8gKmBtsOMVS4=";

Somehow the hash changed again

From ofborg sha256-4vf68Rga2Z+PYIdfzzmDtfjCQVbr8RWiVG29c/UDVsQ=
