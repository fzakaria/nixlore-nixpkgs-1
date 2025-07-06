From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Sun, 06 Jul 2025 16:45:57 +0000
Message-ID: <422943.rc2188462998@nixpkgs.nixlore.dev>
In-Reply-To: <422943.patch.fe16ed6e3bf0@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev> <422943.patch.fe16ed6e3bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#discussion_r2188462998
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -287,6 +287,43 @@ in
> [...]
> +        To configure Discord auth, you'll need to create an application at
> +        https://discord.com/developers/applications/
> +
> +        See https://docs.getoutline.com/s/hosting/doc/discord-g4JdWFFub6
> +        for details on setting up your Discord app.
> +      '';
> +      default = null;
> +      type = lib.types.nullOr (

A bit unnecessary `null` imho
```suggestion
      default = { };
      type =
