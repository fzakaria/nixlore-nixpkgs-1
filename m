From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Mon, 09 Jun 2025 07:23:43 +0000
Message-ID: <415209.rc2135189780@nixpkgs.nixlore.dev>
In-Reply-To: <415209.rc2135186708@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.rc2135186708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2135189780
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ninja,
> +  cmake,
> +  libuuid,
> +  makeWrapper,
> +  llvmPackages_18,
> +  fetchFromGitHub,
> +}:
> +llvmPackages_18.stdenv.mkDerivation rec {

Yeah I tried it with the latest and it failed, and I also tried with version 9 (project recommended) but no dice. 18 was the only one that really worked.
