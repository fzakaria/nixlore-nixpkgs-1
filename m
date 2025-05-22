From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 22 May 2025 00:47:26 +0000
Message-ID: <406740.rc2101416010@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2101074437@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2101074437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101416010
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/columnar.nix b/pkgs/development/cuda-modules/db/columnar.nix
> @@ -0,0 +1,50 @@
> [...]
> +  unit = 1;
> +  Unit = enum [ unit ];
> +in
> +{
> +  inherit unit Unit;
> +  SetOfStr = attrsOf Unit;
> +
> +  # :: Column -> MkOptionArgs -> MkOptionArgs -> Option

I'll replace `Column` with... maybe `attrsOf T`?
