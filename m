From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.2.0 -> 0.3.0
Date: Wed, 13 Nov 2024 12:20:35 +0000
Message-ID: <355653.rc1840168133@nixpkgs.nixlore.dev>
In-Reply-To: <355653.patch.ed2a1f9299cb@nixpkgs.nixlore.dev>
References: <355653@nixpkgs.nixlore.dev> <355653.patch.ed2a1f9299cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355653#discussion_r1840168133
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
> @@ -6,36 +6,44 @@
> [...]
> +
> +  versionCheckProgramArg = [ "--version" ];
>  
>    meta = {
>      description = "Syntax-aware git merge driver for a growing collection of programming languages and file formats";
> -    mainProgram = "mergiraf";
> -    homepage = "https://mergiraf.org/";
> +    homepage = "https://codeberg.org/mergiraf/mergiraf";

Why? The previous value seems better to me.
