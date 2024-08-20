From: "Harbiinger" <Harbiinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] New package ankama-launcher
Date: Tue, 20 Aug 2024 11:42:34 +0000
Message-ID: <336028.rc1723170084@nixpkgs.nixlore.dev>
In-Reply-To: <336028.rc1723059448@nixpkgs.nixlore.dev>
References: <336028@nixpkgs.nixlore.dev> <336028.rc1723059448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336028#discussion_r1723170084
X-GitHub-Login: Harbiinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  extraPkgs = pkgs: [
> +    pkgs.wine
> +  ];
> +
> +  meta = {
> +    description = "Ankama Launcher";
> +    longDescription = ''Ankama Launcher is a portal that lets you access all of Ankama's many universes with just a single click! Connect to our video games, VOD animations, webtoons, and even our livestreams! Download updates, stay up to date with the latest news, and chat with your friends!
> +    If you have a wine error when running Dofus, delete or rename the cinematics directory. More infos on https://harbiinger.xyz/content/dofus'';

this directory will only appear if the user download the game Dofus and it can't be installed without using the launcher. Unfortunately I don't think I can automatically remove/rename it. Maybe I could add the instructions to the longDescription if it's better
