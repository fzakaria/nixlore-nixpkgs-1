From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmamba: 1.5.8 -> 2.0.4; python312Packages.libmambapy: fix build; python312Packages.conda-libmamba-solver
Date: Sat, 21 Dec 2024 13:18:49 +0000
Message-ID: <359244.rc1894627721@nixpkgs.nixlore.dev>
In-Reply-To: <359244.patch.5cc0adf8ef8b@nixpkgs.nixlore.dev>
References: <359244@nixpkgs.nixlore.dev> <359244.patch.5cc0adf8ef8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359244#discussion_r1894627721
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -14,22 +14,27 @@
>    curl,
>    libarchive,
>    zstd,
> +  nix-update-script,
>    bzip2,
> -  python3Packages,
> +  python3Packages ? null,

Why?
