From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: fix `checkPhase` on case-insensitive filesystems
Date: Wed, 12 Feb 2025 01:09:14 +0000
Message-ID: <380774.rc1951827015@nixpkgs.nixlore.dev>
In-Reply-To: <380774.rc1951795570@nixpkgs.nixlore.dev>
References: <380774@nixpkgs.nixlore.dev> <380774.rc1951795570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380774#discussion_r1951827015
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

Yeah. This was from a previous revision where I only set `postPatch` for Darwin. Let me remove it.
