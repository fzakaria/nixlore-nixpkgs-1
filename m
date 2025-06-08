From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-pydantic-field: init at 0.3.13
Date: Sun, 08 Jun 2025 05:29:07 +0000
Message-ID: <411727.rc2134424863@nixpkgs.nixlore.dev>
In-Reply-To: <411727.patch.ff93fe234660@nixpkgs.nixlore.dev>
References: <411727@nixpkgs.nixlore.dev> <411727.patch.ff93fe234660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411727#discussion_r2134424863
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pydantic-field/default.nix b/pkgs/development/python-modules/django-pydantic-field/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-pydantic-field";
> +  version = "v0.3.12";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "surenkov";
> +    repo = pname;

```suggestion
    repo = "django-pydantic-field";
```
- #277994
