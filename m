From: "asamonik" <asamonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expresslrs-configurator: init at 1.7.11
Date: Fri, 22 Nov 2024 20:06:11 +0000
Message-ID: <337022.rc1854587876@nixpkgs.nixlore.dev>
In-Reply-To: <337022.rc1852029668@nixpkgs.nixlore.dev>
References: <337022@nixpkgs.nixlore.dev> <337022.rc1852029668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337022#discussion_r1854587876
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expresslrs-configurator/package.nix b/pkgs/by-name/ex/expresslrs-configurator/package.nix
> @@ -0,0 +1,101 @@
> +{
> +  stdenv,
> +  fetchzip,
> +  autoPatchelfHook,
> +  lib,
> +  makeWrapper,
> +  electron_27,

I now upgraded to Electron 33 but it is throwing the same error with the missing devices folder. I am new to nix packaging and I am unsure how to investigate this error further. Thank you for your help!
