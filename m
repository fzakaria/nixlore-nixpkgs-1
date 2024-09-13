From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Fri, 13 Sep 2024 19:41:56 +0000
Message-ID: <326699.rc1759404865@nixpkgs.nixlore.dev>
In-Reply-To: <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1759404865
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    rev = "f01d4278c66e065e64bc934cd01e4f2952f613d7";
> +    hash = "sha256-ok3ortmy5dm3zZdH+3tAvOIRDrDxDDXBjxBC3nGdHDM=";
> +  };
> +
> +  patches = [
> +    # Case of https://github.com/NixOS/nixpkgs/issues/144170
> +    # Remove if/when https://github.com/libsdl-org/SDL/pull/10246 is merged
> +    ./0001-cmake-use-FULL-install-directory-variants-in-pkg-con.patch

Maybe switch to https://github.com/libsdl-org/SDL/pull/10826, since the original submission got rejected?
