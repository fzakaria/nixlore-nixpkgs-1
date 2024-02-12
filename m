From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Mon, 12 Feb 2024 21:05:46 +0000
Message-ID: <285561.rc1486772008@nixpkgs.nixlore.dev>
In-Reply-To: <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev> <285561.patch.7782d26fb9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1486772008
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    flask
> +    httpx
> +    pydantic
> +    pytestCheckHook
> +    rich
> +    setuptools

I had to re-add httpx and rich as check dependencies
