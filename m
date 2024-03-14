From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsequent-sparkling: init at 0-unstable-2024-03-07
Date: Thu, 14 Mar 2024 16:20:04 +0000
Message-ID: <295758.rc1525160346@nixpkgs.nixlore.dev>
In-Reply-To: <295758.patch.4da023fe6ae0@nixpkgs.nixlore.dev>
References: <295758@nixpkgs.nixlore.dev> <295758.patch.4da023fe6ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295758#discussion_r1525160346
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subsequent-sparkling/package.nix b/pkgs/by-name/su/subsequent-sparkling/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenvNoCC, fetchzip, fetchurl }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "subsequent-sparkling";
> +  version = "0-unstable-2024-03-07";
> +
> +  src = fetchzip {
> +    url = "https://drive.google.com/uc?export=download&id=1t1ljGAQQjllcjKDCD3MyqOiL7_3mH3cS";

Do we have better alternatives? Try web.archive.org is not.
