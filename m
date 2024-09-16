From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Mon, 16 Sep 2024 09:35:30 +0000
Message-ID: <336611.rc1760824106@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727746037@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727746037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1760824106
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wiseunpacker/default.nix b/pkgs/tools/archivers/wiseunpacker/default.nix
> @@ -0,0 +1,40 @@
> +{ fetchFromGitHub
> +, buildDotnetModule
> +, dotnetCorePackages
> +, pkgs
> +}:
> +let
> +  version = "1.3.3";

https://github.com/mnadareski/WiseUnpacker/issues/5
