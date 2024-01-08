From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpuset: 1.6 -> 1.6.2
Date: Mon, 08 Jan 2024 16:23:52 +0000
Message-ID: <279590.rc1444952942@nixpkgs.nixlore.dev>
In-Reply-To: <279590.rc1444602649@nixpkgs.nixlore.dev>
References: <279590@nixpkgs.nixlore.dev> <279590.rc1444602649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279590#discussion_r1444952942
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpuset/package.nix b/pkgs/by-name/cp/cpuset/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-fW0SXNI10pb6FTn/2TOqxP9qlys0KL/H9m//NjslUaY=";
> +  };
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  checkPhase = ''
> +    cd t
> +    make

Done.
