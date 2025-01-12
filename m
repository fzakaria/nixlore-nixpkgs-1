From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinxcontrib-jinjadomain: init at 0.5.1
Date: Sun, 12 Jan 2025 20:50:35 +0000
Message-ID: <335822.rc1912534375@nixpkgs.nixlore.dev>
In-Reply-To: <335822.patch.08ffc80b0b2d@nixpkgs.nixlore.dev>
References: <335822@nixpkgs.nixlore.dev> <335822.patch.08ffc80b0b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335822#discussion_r1912534375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-frzcrUnJna8wmKbsC7wduazLSZ8lzOKOCf75Smk675E=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ sphinx ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

If there are no tests, we don't need this hook
