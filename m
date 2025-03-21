From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Fri, 21 Mar 2025 04:20:09 +0000
Message-ID: <391587.rc2006823591@nixpkgs.nixlore.dev>
In-Reply-To: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev> <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#discussion_r2006823591
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  lib,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pyproject = true;
> +
> +  rev = "961bda027ffa9fcd8bbe99d5b8809cc0eaa86464";
> +  pname = "git-of-theseus";
> +  version = builtins.substring 0 7 rev;

Version should be `0-unstable-$DATE_OF_COMMIT`
