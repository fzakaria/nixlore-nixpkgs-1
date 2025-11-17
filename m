From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegli: init at 0-unstable-2025-02-11
Date: Mon, 17 Nov 2025 21:12:16 +0000
Message-ID: <413118.rc2535528179@nixpkgs.nixlore.dev>
In-Reply-To: <413118.rc2533940617@nixpkgs.nixlore.dev>
References: <413118@nixpkgs.nixlore.dev> <413118.rc2533940617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413118#discussion_r2535528179
X-GitHub-Login: leiserfg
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

Seems like @jwillikers  is not available, do we need to wait, or can one of us to make a commit on top of this one?
