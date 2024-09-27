From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Fri, 27 Sep 2024 23:58:07 +0000
Message-ID: <344687.rc1779313059@nixpkgs.nixlore.dev>
In-Reply-To: <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1779313059
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "lavalink";
> +  version = "4.0.8";
> +
> +  src = fetchurl {
> +    url = "https://github.com/lavalink-devs/${finalAttrs.name}/releases/download/${finalAttrs.version}/Lavalink.jar";

avoid use `finalAttrs.name`
