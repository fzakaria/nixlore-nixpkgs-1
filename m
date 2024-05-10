From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pprof: unstable-2024-02-27 -> 0-unstable-2024-05-09
Date: Fri, 10 May 2024 23:01:47 +0000
Message-ID: <310619.rc1597289391@nixpkgs.nixlore.dev>
In-Reply-To: <310619.patch.0cd61c1ba150@nixpkgs.nixlore.dev>
References: <310619@nixpkgs.nixlore.dev> <310619.patch.0cd61c1ba150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310619#discussion_r1597289391
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
> @@ -5,20 +5,19 @@
>  
>  buildGoModule rec {
>    pname = "pprof";
> -  version = "unstable-2024-02-27";
> +  version = "unstable-2024-05-09";

This doesn't follow the unstable version guideline anymore: https://github.com/NixOS/nixpkgs/blob/87f9e7dd92cd063a5a27a009d0fee25c84f16c83/pkgs/README.md#package-naming
