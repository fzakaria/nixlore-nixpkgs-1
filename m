From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] New package ankama-launcher
Date: Tue, 20 Aug 2024 10:01:17 +0000
Message-ID: <336028.rc1723048021@nixpkgs.nixlore.dev>
In-Reply-To: <336028.r2247540338@nixpkgs.nixlore.dev>
References: <336028@nixpkgs.nixlore.dev> <336028.r2247540338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336028#discussion_r1723048021
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = {
> +    description = "Ankama Launcher";
> +    longDescription = ''Ankama Launcher is a portal that lets you access all of Ankama's many universes with just a single click! Connect to our video games, VOD animations, webtoons, and even our livestreams! Download updates, stay up to date with the latest news, and chat with your friends!
> +    If you have a wine error when running Dofus, delete or rename the cinematics directory. More infos on https://harbiinger.xyz/content/dofus'';
> +    homepage = "https://www.ankama.com/en/launcher";
> +    license = lib.licenses.unfree;
> +    mainProgram = "ankama-launcher";
> +    maintainers = with lib.maintainers; [ harbiinger ];

You also need a maintainers entry in `maintainers/maintainer-list.nix`. (Please add it in a separate commit as required by the [Contribution Guidelines](https://github.com/NixOS/nixpkgs/blob/7c125753a51d950d3e8b8bece2cb0c565e5f10c2/CONTRIBUTING.md).)
