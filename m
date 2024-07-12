From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-base: add git & rsync
Date: Fri, 12 Jul 2024 00:20:22 +0000
Message-ID: <325511.rc1674862283@nixpkgs.nixlore.dev>
In-Reply-To: <325511.rc1674787022@nixpkgs.nixlore.dev>
References: <325511@nixpkgs.nixlore.dev> <325511.rc1674787022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325511#discussion_r1674862283
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
> @@ -46,5 +46,12 @@ with lib;
>      done
>    '';
>  
> +  environment.defaultPackages = with pkgs; [
> +    # Include some version control tools.

Will do that later.
