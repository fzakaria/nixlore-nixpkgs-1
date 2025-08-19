From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Tue, 19 Aug 2025 17:42:54 +0000
Message-ID: <423945.rc2285921665@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2283973657@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2283973657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2285921665
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    gmp
> +    jansson
> +    libxml2
> +    libxslt
> +    pkg-config
> +    popt
> +    qt6.qtbase
> +    qt6.qtsvg

OK I moved them, it still seems to work.
