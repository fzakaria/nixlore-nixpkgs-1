From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sun, 15 Sep 2024 19:33:03 +0000
Message-ID: <326699.rc1760303852@nixpkgs.nixlore.dev>
In-Reply-To: <326699.rc1759405979@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.rc1759405979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1760303852
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    # Remove if/when https://github.com/libsdl-org/SDL/pull/10246 is merged
> +    ./0001-cmake-use-FULL-install-directory-variants-in-pkg-con.patch
> +  ];
> +
> +  outputs = [
> +    "lib"
> +    "dev"
> +    "out"

I would like to keep it to be safe as we don't know if any more files would be added to this in the future
