From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 22 May 2025 00:45:13 +0000
Message-ID: <406740.rc2101414648@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2095822829@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2095822829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101414648
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/static.nix b/pkgs/development/cuda-modules/db/static.nix
> @@ -0,0 +1,82 @@
> +let
> +  columnar = import ./columnar.nix;

> 'd rather see this ... take `{ config, lib, ...}:`

Wdym?
