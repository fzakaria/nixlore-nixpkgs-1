From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: fix build on Darwin
Date: Sun, 04 May 2025 18:51:28 +0000
Message-ID: <403523.rc2072683806@nixpkgs.nixlore.dev>
In-Reply-To: <403523.patch.313fbbd10157@nixpkgs.nixlore.dev>
References: <403523@nixpkgs.nixlore.dev> <403523.patch.313fbbd10157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403523#discussion_r2072683806
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdcc/package.nix b/pkgs/by-name/sd/sdcc/package.nix
> @@ -1,6 +1,7 @@
>  {
>    lib,
>    stdenv,
> +  fetchpatch,

This seems unused.
