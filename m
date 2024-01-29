From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Mon, 29 Jan 2024 09:59:25 +0000
Message-ID: <284580.rc1469347253@nixpkgs.nixlore.dev>
In-Reply-To: <284580.rc1469141927@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.rc1469141927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1469347253
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,71 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, colorVariants ? []

Fixed
