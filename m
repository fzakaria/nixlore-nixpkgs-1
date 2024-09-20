From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] disko: depend on nixos-install directly
Date: Fri, 20 Sep 2024 17:01:25 +0000
Message-ID: <342320.rc1768928072@nixpkgs.nixlore.dev>
In-Reply-To: <342320.patch.95d652982dfb@nixpkgs.nixlore.dev>
References: <342320@nixpkgs.nixlore.dev> <342320.patch.95d652982dfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342320#discussion_r1768928072
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-enter/package.nix b/pkgs/by-name/ni/nixos-enter/package.nix
> @@ -24,5 +24,11 @@ substituteAll {
>      installManPage ${./nixos-enter.8}
>    '';
>  
> -  meta.mainProgram = "nixos-enter";
> +  meta.mainProgram = {
> +    description = "Run a command in a NixOS chroot environment";
> +    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/in/nixos-enter";

ni
