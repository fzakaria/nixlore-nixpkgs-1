From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql/citus: fix syscall filter and add test
Date: Fri, 07 Feb 2025 21:00:09 +0000
Message-ID: <379769.rc1947186924@nixpkgs.nixlore.dev>
In-Reply-To: <379769.rc1947160722@nixpkgs.nixlore.dev>
References: <379769@nixpkgs.nixlore.dev> <379769.rc1947160722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379769#discussion_r1947186924
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/citus.nix b/nixos/tests/postgresql/citus.nix
> @@ -0,0 +1,159 @@
> [...]
> +  makeTest,
> +  genTests,
> +}:
> +
> +let
> +  inherit (pkgs) lib;
> +
> +  # commands taken straight from the README at https://github.com/citusdata/citus?tab=readme-ov-file#using-citus

Good point. The project is under GNU Affero, but it's ambiguous about where the README falls and whether this test is a "derivative" of the program. I'll take a look and invent a test in the worst case.
