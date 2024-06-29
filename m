From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: unstable-2023-09-20 -> unstable-2024-06-28
Date: Sat, 29 Jun 2024 11:56:57 +0000
Message-ID: <323333.rc1659788882@nixpkgs.nixlore.dev>
In-Reply-To: <323333.patch.890324d9c7f9@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev> <323333.patch.890324d9c7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333#discussion_r1659788882
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -46,24 +48,24 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
> -  checkPhase = ''
> +  preCheck = ''
>      # tests attempt to cache bitstreams
>      # for linux:
>      export XDG_CACHE_HOME=$TMPDIR
>      # for darwin:
>      export HOME=$TMPDIR

The PYTHONWARNINGS environment variable is able to silence the deprecation warnings ;)
