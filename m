From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi-pytest: 2025.4.0 -> 2025.5.0
Date: Tue, 03 Jun 2025 08:43:36 +0000
Message-ID: <413379.rc2123154336@nixpkgs.nixlore.dev>
In-Reply-To: <413379.patch.1be761d91ca2@nixpkgs.nixlore.dev>
References: <413379@nixpkgs.nixlore.dev> <413379.patch.1be761d91ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413379#discussion_r2123154336
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi-pytest/default.nix b/pkgs/development/python-modules/mpi-pytest/default.nix
> @@ -11,14 +11,14 @@
> [...]
>      owner = "firedrakeproject";
>      repo = "mpi-pytest";
>      tag = "v${version}";
> -    hash = "sha256-r9UB5H+qAJc6k2SVAiOCI2yRDLNv2zKRmfrAan+cX9I=";
> +    hash = "sha256-Eq53rCM3xwY30BuGUaTH4Nuloc/9kGJMFhspLH04zqE=";
>    };
>  
>    # A temporary fixup to support fork mode with openmpi implementation

this temporary postPatch is no more needed
