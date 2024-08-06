From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Tue, 06 Aug 2024 13:08:24 +0000
Message-ID: <331355.rc1705509681@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1702850401@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1702850401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1705509681
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -127,5 +130,29 @@ buildDotnetModule rec {
>        MattSturgeon
>      ];
>      platforms = lib.platforms.linux;
> +    description = "Game mod installer, creator and manager";
> +    longDescription = ''
> +      ${meta.description}.
> +

[Upstream's readme](https://github.com/Nexus-Mods/NexusMods.App/blob/main/README.md) is as follows:

> Nexus Mods app is a mod installer, creator and manager for all your popular games.
> 
> Easy to use, runs on your standard Windows PC and Linux alike. Don't waste time troubleshooting, play your games, fill those knees with arrows and most importantly, ***Have Fun***!
> 
> Learn more about the App on the [Wiki](https://nexus-mods.github.io/NexusMods.App/)

Perhaps the long description could include some of that along with a note that the app is still experimental?

e.g.:

```suggestion
      A mod installer, creator and manager for all your popular games.

      Currently experimental and undergoing active development,
      new releases may include breaking changes!

```
