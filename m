From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Fri, 29 Nov 2024 17:45:46 +0000
Message-ID: <355762.rc1863816993@nixpkgs.nixlore.dev>
In-Reply-To: <355762.rc1863557212@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev> <355762.rc1863557212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#discussion_r1863816993
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/bcrypt-lib.nix b/pkgs/by-name/do/docmost/bcrypt-lib.nix
> @@ -0,0 +1,49 @@
> [...]
> +    node-pre-gyp
> +  ];
> +
> +  npmBuildScript = "install";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    node-pre-gyp install --build-from-source

Can you elaborate 😅
