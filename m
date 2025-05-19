From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Mon, 19 May 2025 14:18:01 +0000
Message-ID: <406740.rc2095823765@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2095823765
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/static.nix b/pkgs/development/cuda-modules/db/static.nix
> @@ -0,0 +1,82 @@
> +let
> +  columnar = import ./columnar.nix;
> +  lib = import ../../../../lib;
> +
> +  unit = 1;
> +  listToSetOfStr = lst: builtins.listToAttrs (map (name: lib.nameValuePair name unit) lst);

Unintuitive/over-engineered?
