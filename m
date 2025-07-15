From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-pydantic-field: init at 0.3.13
Date: Tue, 15 Jul 2025 02:56:43 +0000
Message-ID: <411727.rc2206176894@nixpkgs.nixlore.dev>
In-Reply-To: <411727.patch.ff93fe234660@nixpkgs.nixlore.dev>
References: <411727@nixpkgs.nixlore.dev> <411727.patch.ff93fe234660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411727#discussion_r2206176894
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pydantic-field/default.nix b/pkgs/development/python-modules/django-pydantic-field/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "django-pydantic-field";
> +    rev = version;
> +    hash = "sha256-rlnS67OGljWD8Sbyutb43txAH0jA2+8ju1ntSEP3whM=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [

Use modern lingo.

```suggestion
  build-system = [ setuptools ];

  dependencies = [
```
