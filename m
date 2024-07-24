From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinyarray: init at 1.2.4
Date: Wed, 24 Jul 2024 08:42:12 +0000
Message-ID: <329575.rc1689383444@nixpkgs.nixlore.dev>
In-Reply-To: <329575.patch.48efc1ab85f3@nixpkgs.nixlore.dev>
References: <329575@nixpkgs.nixlore.dev> <329575.patch.48efc1ab85f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329575#discussion_r1689383444
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinyarray/default.nix b/pkgs/development/python-modules/tinyarray/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ pname ];
> +
> +  meta = with lib; {

Better to avoid `with lib`
