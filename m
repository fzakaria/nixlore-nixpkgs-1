From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: fix build
Date: Mon, 28 Oct 2024 14:53:22 +0000
Message-ID: <351656.rc1819217515@nixpkgs.nixlore.dev>
In-Reply-To: <351656.patch.a36acd015126@nixpkgs.nixlore.dev>
References: <351656@nixpkgs.nixlore.dev> <351656.patch.a36acd015126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351656#discussion_r1819217515
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotbot/package.nix b/pkgs/by-name/do/dotbot/package.nix
> @@ -19,13 +20,17 @@ python3Packages.buildPythonApplication rec {
>      patchShebangs bin/dotbot
>    '';
>  
> +  patches = [
> +    ./0001-fix-build.patch

Comment: The purpose of the patch, whether having tracking PR, and when to remove it
