From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraftia: init at 1.0
Date: Wed, 18 Oct 2023 14:28:38 +0000
Message-ID: <261705.rc1363990761@nixpkgs.nixlore.dev>
In-Reply-To: <261705@nixpkgs.nixlore.dev>
References: <261705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261705#discussion_r1363990761
X-GitHub-Login: wegank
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

Where does this version come from?
