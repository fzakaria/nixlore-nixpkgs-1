From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Mon, 30 Dec 2024 00:05:03 +0000
Message-ID: <359102.rc1899213206@nixpkgs.nixlore.dev>
In-Reply-To: <359102.rc1899202225@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev> <359102.rc1899202225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#discussion_r1899213206
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-docs/package.nix b/pkgs/by-name/cr/craft-docs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "craft-docs";
> +  version = "2.8.8";
> +
> +  src = fetchurl {
> +    name = "Craft.dmg";
> +    url = "https://res.craft.do/native/sparkle/Craft.dmg";
> +    hash = "sha256-5IlzPLzUZmMFEyL2tNDXjvb86/CW4dscVzbnNipKrek=";

It's not that I don't like any particular archive, I'm just not sure of the legality of it. See the issue linked a bit up. You are right about breakages, though.
