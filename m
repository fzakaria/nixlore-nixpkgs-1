From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lparchive2epub: init at 1.2.3
Date: Fri, 22 Nov 2024 12:33:32 +0000
Message-ID: <355068.rc1853846890@nixpkgs.nixlore.dev>
In-Reply-To: <355068.patch.6fa722d308a1@nixpkgs.nixlore.dev>
References: <355068@nixpkgs.nixlore.dev> <355068.patch.6fa722d308a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355068#discussion_r1853846890
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/lparchive2epub/package.nix b/pkgs/by-name/lp/lparchive2epub/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  pkgs,
> +  python3,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

I think python3Packages is preferred over python3.pkgs
