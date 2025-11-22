From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegli: init at 0-unstable-2025-02-11
Date: Sat, 22 Nov 2025 16:12:52 +0000
Message-ID: <413118.rc2553218417@nixpkgs.nixlore.dev>
In-Reply-To: <413118.rc2533940617@nixpkgs.nixlore.dev>
References: <413118@nixpkgs.nixlore.dev> <413118.rc2533940617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413118#discussion_r2553218417
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    "out"
> +    "man"
> +  ];
> +
> +  nativeBuildInputs = [
> +    asciidoc
> +    cmake
> +    gtest

I'm still here, fyi, but will close in favor of #462987.  Thanks @leiserfg!
