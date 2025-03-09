From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexpect: init at 1.0.22
Date: Sun, 09 Mar 2025 19:56:35 +0000
Message-ID: <388026.rc1986407456@nixpkgs.nixlore.dev>
In-Reply-To: <388026.rc1985745017@nixpkgs.nixlore.dev>
References: <388026@nixpkgs.nixlore.dev> <388026.rc1985745017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388026#discussion_r1986407456
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexpect/default.nix b/pkgs/development/python-modules/pyexpect/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [
> +    unittestCheckHook
> +  ];

Package does not use pytest, it does run with pytest but 1 test passes with unittest while failing with pytest.
