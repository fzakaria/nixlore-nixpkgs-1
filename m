From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 05 Aug 2025 19:07:25 +0000
Message-ID: <418848.rc2255116188@nixpkgs.nixlore.dev>
In-Reply-To: <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2255116188
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +let
> +  yarn-berry = yarn-berry_4;
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bitfocus-companion";
> +  version = "4.0.2";

Could you update to the latest version? Add an [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) and try running it with [`nix-update`](https://github.com/Mic92/nix-update/)` --use-update-script bitfocus-companion`.
