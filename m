From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchyourlan: init at 2.0.4
Date: Fri, 25 Oct 2024 16:33:57 +0000
Message-ID: <338842.rc1817015760@nixpkgs.nixlore.dev>
In-Reply-To: <338842.rc1816464267@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev> <338842.rc1816464267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842#discussion_r1817015760
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchyourlan/package.nix b/pkgs/by-name/wa/watchyourlan/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  makeBinaryWrapper,
> +  lib,
> +  arp-scan,
> +}:
> +buildGoModule rec {
> +  pname = "watchyourlan";
> +  version = "2.0.4";
> +

Done.
