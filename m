From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-pydantic-field: init at 0.3.13
Date: Tue, 15 Jul 2025 02:59:05 +0000
Message-ID: <411727.rc2206179263@nixpkgs.nixlore.dev>
In-Reply-To: <411727.patch.ff93fe234660@nixpkgs.nixlore.dev>
References: <411727@nixpkgs.nixlore.dev> <411727.patch.ff93fe234660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411727#discussion_r2206179263
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pydantic-field/default.nix b/pkgs/development/python-modules/django-pydantic-field/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    django
> +    pydantic
> +  ];
> +
> +  meta = with lib; {
> +    description = "Django JSONField with Pydantic models as a Schema";

Allows automated updates to embed the changelog URL, which in turn makes reviews faster.

```suggestion
    changelog = "https://github.com/surenkov/django-pydantic-field/releases/tag/${src.tag}";
    description = "Django JSONField with Pydantic models as a Schema";
```
