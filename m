From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.2.0 -> 0.3.0
Date: Wed, 13 Nov 2024 12:32:44 +0000
Message-ID: <355653.rc1840187365@nixpkgs.nixlore.dev>
In-Reply-To: <355653.rc1840168133@nixpkgs.nixlore.dev>
References: <355653@nixpkgs.nixlore.dev> <355653.rc1840168133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355653#discussion_r1840187365
X-GitHub-Login: genga898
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

Merge Conflict on my local branch, created a new one with the changes, can be reverted to the original one.
