From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: 1.0.0-alpha.1 -> 1.0.0-alpha.2
Date: Sun, 27 Oct 2024 23:11:29 +0000
Message-ID: <350941.rc1818206247@nixpkgs.nixlore.dev>
In-Reply-To: <350941.rc1818205385@nixpkgs.nixlore.dev>
References: <350941@nixpkgs.nixlore.dev> <350941.rc1818205385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350941#discussion_r1818206247
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -1,32 +1,28 @@
> [...]
> +, libxkbcommon
> +, wayland
> +, xorg
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "cosmic-edit";
> +  pname = "cosmic-files";

I could remove pname if there is another thing to use, I think the other packages use it?
