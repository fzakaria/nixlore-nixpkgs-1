From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: 5.10.4 -> 5.11
Date: Wed, 16 Apr 2025 07:26:20 +0000
Message-ID: <398994.rc2046260779@nixpkgs.nixlore.dev>
In-Reply-To: <398994.rc2045838091@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev> <398994.rc2045838091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994#discussion_r2046260779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -40,13 +40,13 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -  patches = [
> -    # FIXME This shouldn't be necessary and probably has to do with some dependency mismatch.
> -    ./cache.lock.patch
> -  ];
> +  # patches = [
> +  #   # FIXME This shouldn't be necessary and probably has to do with some dependency mismatch.
> +  #   ./cache.lock.patch
> +  # ];

Yes, I forgot to remove it. Done
