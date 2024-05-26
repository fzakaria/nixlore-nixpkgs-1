From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.latex2pydata: init at 0.2.0
Date: Sun, 26 May 2024 19:58:37 +0000
Message-ID: <314745.rc1615318731@nixpkgs.nixlore.dev>
In-Reply-To: <314745.rc1615223698@nixpkgs.nixlore.dev>
References: <314745@nixpkgs.nixlore.dev> <314745.rc1615223698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314745#discussion_r1615318731
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latex2pydata/default.nix b/pkgs/development/python-modules/latex2pydata/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-lFYGBFox7fv/vlfqZN3xsh9UIRCQ+C5Cizq9j4RTcJ0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

I think r-ryantm uses the update script to try upgrading periodically.
