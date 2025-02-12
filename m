From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: fix `checkPhase` on case-insensitive filesystems
Date: Wed, 12 Feb 2025 00:33:04 +0000
Message-ID: <380774.rc1951795570@nixpkgs.nixlore.dev>
In-Reply-To: <380774.patch.6ba83bd90d8e@nixpkgs.nixlore.dev>
References: <380774@nixpkgs.nixlore.dev> <380774.patch.6ba83bd90d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380774#discussion_r1951795570
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

This seems to be unnecessary, no?
