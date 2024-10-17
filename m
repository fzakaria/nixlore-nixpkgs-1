From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: init at 2.11.3
Date: Thu, 17 Oct 2024 22:23:19 +0000
Message-ID: <301821.rc1805518464@nixpkgs.nixlore.dev>
In-Reply-To: <301821.rc1804997537@nixpkgs.nixlore.dev>
References: <301821@nixpkgs.nixlore.dev> <301821.rc1804997537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301821#discussion_r1805518464
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypseus-singe/package.nix b/pkgs/by-name/hy/hypseus-singe/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  libzip,
> +  libmpeg2,
> +  bash,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hypseus-singe";
> +  version = "2.11.2";

Updated
