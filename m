From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gdcm: fix build with swig 4.5
Date: Sat, 12 Dec 2026 18:38:36 +0000
Message-ID: <601166.rc4899991311@nixpkgs.nixlore.dev>
In-Reply-To: <601166.patch.fd8377f9bd74@nixpkgs.nixlore.dev>
References: <601166@nixpkgs.nixlore.dev> <601166.patch.fd8377f9bd74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601166#discussion_r4899991311
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdcm/package.nix b/pkgs/by-name/gd/gdcm/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  fetchpatch,

nit: should use `fetchpatch2`, I think
