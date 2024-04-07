From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Sun, 07 Apr 2024 16:03:40 +0000
Message-ID: <302057.rc1555002575@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.d06a34e95d07@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.d06a34e95d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1555002575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, gdb-pt-dump
> +, poetry-core
> +, pythonRelaxDepsHook
> +}:
> +let
> +  # The newest gdb-pt-dump is incompatible with pwndbg 2024.02.14.
> +  # See https://github.com/martinradev/gdb-pt-dump/issues/29
> +  gdb-pt-dump' = gdb-pt-dump.overrideAttrs (oldAttrs: {

Please also adjust version
