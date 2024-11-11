From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brother-dcpl2550dw: init at 4.0.0-1
Date: Mon, 11 Nov 2024 13:04:48 +0000
Message-ID: <321125.rc1836642395@nixpkgs.nixlore.dev>
In-Reply-To: <321125.rc1685800197@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev> <321125.rc1685800197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125#discussion_r1836642395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brother-dcpl2550dw/package.nix b/pkgs/by-name/br/brother-dcpl2550dw/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +, gnugrep
> +, which
> +}:
> +
> +let
> +  arches = [ "x86_64" "i686" "armv7l" ];
> +
> +  runtimeDeps = [

yeah, exactly
