From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-modeltranslation: init at 0.18.11
Date: Fri, 29 Dec 2023 11:33:21 +0000
Message-ID: <276342.rc1438163430@nixpkgs.nixlore.dev>
In-Reply-To: <276342.rc1436618293@nixpkgs.nixlore.dev>
References: <276342@nixpkgs.nixlore.dev> <276342.rc1436618293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276342#discussion_r1438163430
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-modeltranslation/default.nix b/pkgs/development/python-modules/django-modeltranslation/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deschler";
> +    repo = "django-modeltranslation";
> +    rev = "v${version}";
> +    hash = "sha256-WEtTy449z7Fo9+UmiM+QAuUJ5eQ1RFe1HrIqFrY3L9k=";
> +  };
> +
> +  disabled = pythonOlder "3.6";

I don't get it, is it 3.10 or 3.11? Your messages seem to contradict each other... I can't find any information about this, can you link to a definitive resource stating which versions Nix supports?
Besides, even if the line isn't strictly necessary, since the information is available it makes sense to have it in the derivation, right?
