From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachimarupop: init at 2022.07.12
Date: Sat, 18 Nov 2023 02:57:59 +0000
Message-ID: <267767.rc1398046845@nixpkgs.nixlore.dev>
In-Reply-To: <267767.rc1396532486@nixpkgs.nixlore.dev>
References: <267767@nixpkgs.nixlore.dev> <267767.rc1396532486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267767#discussion_r1398046845
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hachimarupop/package.nix b/pkgs/by-name/ha/hachimarupop/package.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "hachimarupop";
> +  version = "2022.07.12";

thanks, i pushed to reflect that.
