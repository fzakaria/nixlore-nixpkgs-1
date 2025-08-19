From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Tue, 19 Aug 2025 17:47:41 +0000
Message-ID: <423945.rc2285930915@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2283973657@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2283973657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2285930915
X-GitHub-Login: alejo7797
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

Oops you'll want to keep `qt6.wrapQtAppsHook` in `nativeBuildInputs`.
