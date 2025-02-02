From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 16:13:31 +0000
Message-ID: <341963.rc1938526475@nixpkgs.nixlore.dev>
In-Reply-To: <341963.rc1938520136@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.rc1938520136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1938526475
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    coverage
> +    django
> +    nox
> +  ];
> +
> +  check = false;

No idea why I did this originally; the tests are passing. Removed.
