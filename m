From: "p4p4j0hn" <p4p4j0hn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brother-dcpl2550dw: init at 4.0.0-1
Date: Fri, 26 Jul 2024 02:11:49 +0000
Message-ID: <321125.rc1692406420@nixpkgs.nixlore.dev>
In-Reply-To: <321125.rc1685800197@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev> <321125.rc1685800197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125#discussion_r1692406420
X-GitHub-Login: p4p4j0hn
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

Is there an example you can point me to? Thanks
