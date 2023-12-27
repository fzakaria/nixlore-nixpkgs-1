From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-modeltranslation: init at 0.18.11
Date: Wed, 27 Dec 2023 17:32:04 +0000
Message-ID: <276342.rc1437170194@nixpkgs.nixlore.dev>
In-Reply-To: <276342.rc1436618140@nixpkgs.nixlore.dev>
References: <276342@nixpkgs.nixlore.dev> <276342.rc1436618140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276342#discussion_r1437170194
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-modeltranslation/default.nix b/pkgs/development/python-modules/django-modeltranslation/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-WEtTy449z7Fo9+UmiM+QAuUJ5eQ1RFe1HrIqFrY3L9k=";
> +  };
> +
> +  disabled = pythonOlder "3.6";
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  nativeCheckInputs = [ pytestCheckHook pytest-cov pytest-django parameterized ];

Done!
