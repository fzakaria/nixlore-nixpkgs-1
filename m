From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: init at 3.14.0
Date: Mon, 16 Dec 2024 16:25:23 +0000
Message-ID: <357118.rc1887127496@nixpkgs.nixlore.dev>
In-Reply-To: <357118.rc1885980250@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev> <357118.rc1885980250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118#discussion_r1887127496
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  npmDepsHash = "sha256-rahrIhB0GhqvzN2Vu6137Cywr19aQ70gVbNSSYzFD+s=";
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  dontNpmBuild = true;
> +
> +  postPatch = ''
> +    export PUPPETEER_SKIP_DOWNLOAD=1
> +  '';

Heads up, it looks like you forgot to push the change
