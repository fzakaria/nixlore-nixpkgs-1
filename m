From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-player: init at unstable-2024-03-13
Date: Thu, 24 Oct 2024 17:39:32 +0000
Message-ID: <350710.rc1815474434@nixpkgs.nixlore.dev>
In-Reply-To: <350710.rc1813121511@nixpkgs.nixlore.dev>
References: <350710@nixpkgs.nixlore.dev> <350710.rc1813121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350710#discussion_r1815474434
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  dontUseJustBuild = true;
> +
> +  justFlags = [
> +    "--set prefix ${placeholder "out"}"
> +    "--set"
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-player"
> +  ];

Also, please note that when I mentioned "inconsistent formatting", I was talking about formatting in general, not the failing linter (which does obviously need addressing).
