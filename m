From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: 5.10.4 -> 5.11
Date: Thu, 17 Apr 2025 09:56:50 +0000
Message-ID: <398994.rc2048632434@nixpkgs.nixlore.dev>
In-Reply-To: <398994.rc2046899325@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev> <398994.rc2046899325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994#discussion_r2048632434
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -40,14 +40,9 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      tag = "weblate-${version}";
> -    hash = "sha256-ReODTMaKMkvbaR8JETSeOrXxQIsL1Vy1pjKYWo5mw+A=";
> +    hash = "sha256-A1XnXr97DhAZpDlttsMTBjOgdSO/bEN5jfOgZrzcxQo=";
>    };
>  
> -  patches = [
> -    # FIXME This shouldn't be necessary and probably has to do with some dependency mismatch.
> -    ./cache.lock.patch

I don't have time to remove my little hack I'm afraid. Can't we just go on by leaving the patch in it?
