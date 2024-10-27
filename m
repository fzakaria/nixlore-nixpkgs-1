From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 27 Oct 2024 09:49:27 +0000
Message-ID: <289760.rc1818025915@nixpkgs.nixlore.dev>
In-Reply-To: <289760.patch.c9ac7aafe433@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev> <289760.patch.c9ac7aafe433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1818025915
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    runHook preCheck
> +    DJANGO_SETTINGS_MODULE=tests.settings ${python.interpreter} runtests.py
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "An extensible user-registration app for Django. ";
> +    homepage = "https://github.com/ubernostrum/django-registration/tree/trunk";

```suggestion
    homepage = "https://github.com/ubernostrum/django-registration";
```
