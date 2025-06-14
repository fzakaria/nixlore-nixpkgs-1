From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Sat, 14 Jun 2025 12:26:30 +0000
Message-ID: <416667.rc2146923796@nixpkgs.nixlore.dev>
In-Reply-To: <416667.patch.90da89f94f83@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev> <416667.patch.90da89f94f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#discussion_r2146923796
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
> @@ -108,23 +112,10 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i '/AT_TESTED/d' libmu_scm/tests/testsuite.at
> -    # Provide libraries for mhn.
> -    export LD_LIBRARY_PATH=$(pwd)/lib/.libs
> -  '';
>  
> -  postCheck = ''
> -    unset LD_LIBRARY_PATH
> -  '';

You've verified that whatever problems required these to be added have been solved?  Could you explain a bit in the relevant commit message?
