From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectacle: use minimal opencv
Date: Mon, 27 May 2024 12:04:22 +0000
Message-ID: <314691.rc1615959774@nixpkgs.nixlore.dev>
In-Reply-To: <314691.rc1615956996@nixpkgs.nixlore.dev>
References: <314691@nixpkgs.nixlore.dev> <314691.rc1615956996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314691#discussion_r1615959774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -80,6 +80,12 @@
>  , doxygen
>  , graphviz-nox
>  
> +, runAccuracyTests ? true
> +, runPerformanceTests ? false
> +# Modules to enable via BUILD_LIST to build a customized opencv.
> +# An empty lists means this setting is ommited which matches upstreams default.
> +, enabledModules ? [ ]

I had that first but I wanted to convey that this should be a list and switched to that
