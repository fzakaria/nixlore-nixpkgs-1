From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expresslrs-configurator: init at 1.7.11
Date: Thu, 21 Nov 2024 13:06:28 +0000
Message-ID: <337022.rc1852029668@nixpkgs.nixlore.dev>
In-Reply-To: <337022.patch.a5d52180318b@nixpkgs.nixlore.dev>
References: <337022@nixpkgs.nixlore.dev> <337022.patch.a5d52180318b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337022#discussion_r1852029668
X-GitHub-Login: FliegendeWurst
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

Electron 27 is marked as insecure. Is the program not compatible with newer versions?
