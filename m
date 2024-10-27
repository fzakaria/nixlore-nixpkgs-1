From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 27 Oct 2024 09:50:40 +0000
Message-ID: <289760.rc1818026147@nixpkgs.nixlore.dev>
In-Reply-To: <289760.patch.a15a85f4a156@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev> <289760.patch.a15a85f4a156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1818026147
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cryptography
> +    django
> +    djangorestframework
> +    josepy
> +    requests
> +  ];
> +
> +  checkPhase = ''

Requires runHook preCheck postCheck
