From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: fix compilation on aarch64-linux
Date: Wed, 06 Nov 2024 10:31:12 +0000
Message-ID: <353983.rc1830764612@nixpkgs.nixlore.dev>
In-Reply-To: <353983.rc1830754482@nixpkgs.nixlore.dev>
References: <353983@nixpkgs.nixlore.dev> <353983.rc1830754482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353983#discussion_r1830764612
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -178,6 +178,7 @@ in mkDerivation rec {
>      "-DENABLE_TESTS=OFF"
>      "-DCOMPILER_CACHE=disabled"
>      "-DENABLE_EMBEDDED_COMPILER=ON"
> +    "-DNO_ARMV81_OR_HIGHER=1"

Done
