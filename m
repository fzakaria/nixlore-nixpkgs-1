From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: fix build
Date: Sun, 03 Nov 2024 09:25:58 +0000
Message-ID: <351656.rc1826928998@nixpkgs.nixlore.dev>
In-Reply-To: <351656.rc1819217515@nixpkgs.nixlore.dev>
References: <351656@nixpkgs.nixlore.dev> <351656.rc1819217515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351656#discussion_r1826928998
X-GitHub-Login: Bot-wxt1221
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

@Aleksanaa Done.
