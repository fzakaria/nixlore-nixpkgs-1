From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Sat, 14 Sep 2024 20:02:04 +0000
Message-ID: <336611.rc1759800454@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727746037@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727746037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1759800454
X-GitHub-Login: corngood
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

I upgraded it locally to 1.4.2 and ran fetch-deps, and it builds okay.  There are no tests here though.  @Gigahawk do you remember what was wrong with it?
