From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 21:47:23 +0000
Message-ID: <331355.rc1700905697@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700781567@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700781567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700905697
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

I'll fix this tomorrow, heading to sleep now.

Thanks for your feedback!
