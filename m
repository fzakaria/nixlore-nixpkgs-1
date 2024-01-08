From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Mon, 08 Jan 2024 19:24:52 +0000
Message-ID: <272895.rc1445228901@nixpkgs.nixlore.dev>
In-Reply-To: <272895.rc1441378203@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.rc1441378203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1445228901
X-GitHub-Login: xanderio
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

It only need iptables in its path and iproute2 isn't required.
