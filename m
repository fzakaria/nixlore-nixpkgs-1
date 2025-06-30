From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: init at 2.4.0
Date: Mon, 30 Jun 2025 21:27:46 +0000
Message-ID: <398620.rc2175997913@nixpkgs.nixlore.dev>
In-Reply-To: <398620.rc2174247964@nixpkgs.nixlore.dev>
References: <398620@nixpkgs.nixlore.dev> <398620.rc2174247964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398620#discussion_r2175997913
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -52,7 +55,10 @@ python3Packages.buildPythonApplication rec {
>        ruamel-yaml-clib
>        tomlkit
>        ujson
> -    ]);
> +    ])
> +    ++ lib.optional enableBuildstreamPlugins [

Resolved, thank you!
