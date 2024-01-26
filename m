From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: init at 23.09
Date: Fri, 26 Jan 2024 07:54:32 +0000
Message-ID: <283850.rc1467321103@nixpkgs.nixlore.dev>
In-Reply-To: <283850.patch.c26e72bbef3c@nixpkgs.nixlore.dev>
References: <283850@nixpkgs.nixlore.dev> <283850.patch.c26e72bbef3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283850#discussion_r1467321103
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -0,0 +1,71 @@
> +{ lib
> +, stdenv

Use `stdenvNoCC` here so that the C compiler is not pulled in as part of the build.
