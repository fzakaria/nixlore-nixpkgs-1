From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Thu, 04 Jan 2024 06:16:00 +0000
Message-ID: <272895.rc1441378203@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1441378203
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -0,0 +1,71 @@
> +{ lib
> +, buildGoModule
> +, buildNpmPackage
> +, fetchFromGitHub
> +, makeWrapper
> +, iproute2

Have not been able to test, is iproute2 enough? I think it requires both iptables and ip (iproute2).
