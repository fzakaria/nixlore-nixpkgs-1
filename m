From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at unstable-2023-11-25
Date: Sat, 19 Apr 2025 13:33:43 +0000
Message-ID: <386169.rc2051482783@nixpkgs.nixlore.dev>
In-Reply-To: <386169.rc2001988505@nixpkgs.nixlore.dev>
References: <386169@nixpkgs.nixlore.dev> <386169.rc2001988505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386169#discussion_r2051482783
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonApplication {
> +  pname = "git-of-theseus";
> +  version = "0.3.4";

The version must start with a digit as can be read in [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning), the common pattern in this case being 0.3.4-unstable-2023-11-25
