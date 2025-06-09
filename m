From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 09 Jun 2025 18:43:24 +0000
Message-ID: <415184.rc2136266213@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2135042017@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2135042017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2136266213
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  optional-dependencies.snappy-15-knots = [ snappy-15-knots ];
> +
> +  pythonImportsCheck = [ "snappy" ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} setup.py test

Yes, that works.
