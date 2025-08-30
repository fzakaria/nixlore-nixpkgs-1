From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beammp-launcher: init at 2.4.0
Date: Sat, 30 Aug 2025 13:43:54 +0000
Message-ID: <413940.rc2311948581@nixpkgs.nixlore.dev>
In-Reply-To: <413940.rc2311896855@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev> <413940.rc2311896855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940#discussion_r2311948581
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  curl,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  installShellFiles,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "beammp-launcher";
> +  version = "2.4.0";

Yeah. But the SSL problem is still present with their servers, so no way to test. And the hash changed too of course
