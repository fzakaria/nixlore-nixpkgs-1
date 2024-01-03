From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcoo: make deterministic and clean up
Date: Wed, 03 Jan 2024 21:57:18 +0000
Message-ID: <278530.rc1441000004@nixpkgs.nixlore.dev>
In-Reply-To: <278530.rc1440958246@nixpkgs.nixlore.dev>
References: <278530@nixpkgs.nixlore.dev> <278530.rc1440958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278530#discussion_r1441000004
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calcoo/default.nix b/pkgs/applications/misc/calcoo/default.nix
> @@ -3,34 +3,33 @@
> [...]
>    ];
>  
>    dontConfigure = true;
>  
>    buildPhase = ''
>      runHook preBuild
>  
> +    export JAVA_TOOL_OPTIONS="-Dfile.encoding=iso-8859-1"

It works fine
