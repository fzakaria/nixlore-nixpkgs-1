From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 15:40:47 +0000
Message-ID: <341963.rc1938520270@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.39fc872dac93@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.39fc872dac93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1938520270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pythonImportsCheck = [ "django_registration" ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/ubernostrum/django-registration/blob/trunk/docs/changelog.rst";

```suggestion
    changelog = "https://github.com/ubernostrum/django-registration/blob/${version}/docs/changelog.rst";
```
