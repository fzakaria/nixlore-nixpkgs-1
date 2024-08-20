From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] New package ankama-launcher
Date: Tue, 20 Aug 2024 13:33:16 +0000
Message-ID: <336028.rc1723324810@nixpkgs.nixlore.dev>
In-Reply-To: <336028.r2248014233@nixpkgs.nixlore.dev>
References: <336028@nixpkgs.nixlore.dev> <336028.r2248014233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336028#discussion_r1723324810
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      Ankama Launcher is a portal that lets you access all of Ankama's many universes with just a single click! Connect to our video games, VOD animations, webtoons, and even our livestreams! Download updates, stay up to date with the latest news, and chat with your friends!
> +
> +      If you have a wine error when running Dofus, delete or rename the cinematics directory:
> +      go to the directory where you installed the game and do
> +      mv content/gfx/cinematics content/gfx/cinematics_DISABLE
> +
> +      Also don't use a vpn or proxy or you won't be able to download the source or connect to Ankama's servers.
> +    '';

```suggestion
    description = "Ankama Launcher";
    longDescription = ''
      Ankama Launcher is a portal that allows you to access Ankama's video games, VOD animations, webtoons, and livestreams, as well as download updates, stay up to date with the latest news, and chat with your friends.

      If you encounter a `wine` error while running *Dofus*, delete or rename the `cinematics/` directory:
      - Go to the directory where you installed the game and run: `mv content/gfx/cinematics content/gfx/cinematics_DISABLE`
    '';
```
Avoid writing this like an advertisement. The VPN information isn't necessary; VPN users are expected to know that when dealing with third-party servers.
