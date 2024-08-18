From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sismic: init at 1.6.6
Date: Sun, 18 Aug 2024 12:55:10 +0000
Message-ID: <335556.rc1720971232@nixpkgs.nixlore.dev>
In-Reply-To: <335556.rc1720968348@nixpkgs.nixlore.dev>
References: <335556@nixpkgs.nixlore.dev> <335556.rc1720968348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335556#discussion_r1720971232
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sismic/default.nix b/pkgs/development/python-modules/sismic/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    schema
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "sismic" ];
> +
> +  pytestFlagsArray = [ "tests/" ];

No, this is actually required.
