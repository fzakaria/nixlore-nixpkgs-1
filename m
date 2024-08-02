From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Fri, 02 Aug 2024 14:28:10 +0000
Message-ID: <331355.rc1701927341@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700781567@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700781567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1701927341
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,26 +1,21 @@
> [...]
> -, libICE
> -, libSM
> -, libX11
> -, nexusmods-app
> -, runCommand
> -, enableUnfree ? false # Set to true to support RAR format mods
> +{
> +  lib,

I've reverted to everything other than `pname` being sorted alphanumerically
