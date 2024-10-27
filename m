From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.38 -> 4.41
Date: Sun, 27 Oct 2024 15:32:56 +0000
Message-ID: <343981.rc1818125400@nixpkgs.nixlore.dev>
In-Reply-To: <343981.patch.059f99c483b2@nixpkgs.nixlore.dev>
References: <343981@nixpkgs.nixlore.dev> <343981.patch.059f99c483b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343981#discussion_r1818125400
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
> @@ -1,22 +1,23 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "softether";
> -  version = "4.38";
> -  build = "9760";
> +  version = "v4.41-9782-beta";

You can remove the v and put it into the rev for the fetch.
