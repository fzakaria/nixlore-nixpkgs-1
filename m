From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-modeltranslation: init at 0.18.11
Date: Tue, 26 Dec 2023 21:22:21 +0000
Message-ID: <276342.rc1436618293@nixpkgs.nixlore.dev>
In-Reply-To: <276342.patch.c3f21e3dd6db@nixpkgs.nixlore.dev>
References: <276342@nixpkgs.nixlore.dev> <276342.patch.c3f21e3dd6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276342#discussion_r1436618293
X-GitHub-Login: DerDennisOP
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

```suggestion
```
No python version older than 3.11 is supported.
