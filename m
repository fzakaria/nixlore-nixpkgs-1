From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pprof: unstable-2024-02-27 -> 0-unstable-2024-05-09
Date: Sat, 11 May 2024 00:03:35 +0000
Message-ID: <310619.rc1597307945@nixpkgs.nixlore.dev>
In-Reply-To: <310619.rc1597289391@nixpkgs.nixlore.dev>
References: <310619@nixpkgs.nixlore.dev> <310619.rc1597289391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310619#discussion_r1597307945
X-GitHub-Login: hzeller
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

Fixed. Added the missing `0-` prefix.
