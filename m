From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jianpu-ly: init at 1.801
Date: Sat, 03 Aug 2024 01:18:39 +0000
Message-ID: <328894.rc1702426064@nixpkgs.nixlore.dev>
In-Reply-To: <328894.patch.ff0cde38b126@nixpkgs.nixlore.dev>
References: <328894@nixpkgs.nixlore.dev> <328894.patch.ff0cde38b126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328894#discussion_r1702426064
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jianpu-ly/default.nix b/pkgs/development/python-modules/jianpu-ly/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    pname = "jianpu_ly";
> +    sha256 = "sha256-piK9Ym94cKdaHGz/ogX7ylyAF1ww0jCdRXnHN6lu2MI=";
> +  };
> +
> +  nativeBuildInputs = [ lilypond ];
> +
> +  pythonImportsCheck = [ "jianpu_ly" ];
> +  # no tests in shipped with upstream

nit
```suggestion
  pythonImportsCheck = [ "jianpu_ly" ];

  # no tests in shipped with upstream
```
