From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] disko: depend on nixos-install directly
Date: Fri, 20 Sep 2024 17:01:19 +0000
Message-ID: <342320.rc1768928000@nixpkgs.nixlore.dev>
In-Reply-To: <342320.patch.0f6ced7fefbe@nixpkgs.nixlore.dev>
References: <342320@nixpkgs.nixlore.dev> <342320.patch.0f6ced7fefbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342320#discussion_r1768928000
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-install/package.nix b/pkgs/by-name/ni/nixos-install/package.nix
> @@ -29,5 +29,10 @@ substituteAll {
>      installManPage ${./nixos-install.8}
>    '';
>  
> -  meta.mainProgram = "nixos-install";
> +  meta = {
> +    description = "Install bootloader and NixOS";
> +    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/in/nixos-install";

ni
