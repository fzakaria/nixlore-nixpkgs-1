From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memray: cleanup, unskip working tests
Date: Sat, 17 May 2025 21:47:52 +0000
Message-ID: <408106.rc2094216447@nixpkgs.nixlore.dev>
In-Reply-To: <408106.patch.0a7148859b53@nixpkgs.nixlore.dev>
References: <408106@nixpkgs.nixlore.dev> <408106.patch.0a7148859b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408106#discussion_r2094216447
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
> @@ -1,11 +1,11 @@
> [...]
> +  python3Packages,
>    fetchFromGitHub,
> +  pkg-config,
> +  elfutils,
>    libunwind,
>    lz4,
> -  pkg-config,
> -  python3Packages,

Please keep this alphabetically ordered after `lib`.
