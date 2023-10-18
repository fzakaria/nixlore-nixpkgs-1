From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraftia: init at 1.0
Date: Wed, 18 Oct 2023 14:59:46 +0000
Message-ID: <261705.rc1364037453@nixpkgs.nixlore.dev>
In-Reply-To: <261705.rc1363990761@nixpkgs.nixlore.dev>
References: <261705@nixpkgs.nixlore.dev> <261705.rc1363990761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261705#discussion_r1364037453
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/minecraftia/default.nix b/pkgs/data/fonts/minecraftia/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchzip, stdenvNoCC }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "minecraftia";
> +  version = "1.0";

I checked the font's metadata using Birdfont. It is very possible that the author didn't care about versioning and went with 1.0 as the default. As far as I'm aware there are no other versions of this font.
