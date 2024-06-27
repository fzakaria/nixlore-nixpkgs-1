From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-responses: init at 0.5.1
Date: Thu, 27 Jun 2024 12:06:01 +0000
Message-ID: <321862.rc1657018817@nixpkgs.nixlore.dev>
In-Reply-To: <321862.patch.bc28437f2c8e@nixpkgs.nixlore.dev>
References: <321862@nixpkgs.nixlore.dev> <321862.patch.bc28437f2c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321862#discussion_r1657018817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-responses/default.nix b/pkgs/development/python-modules/pytest-responses/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pytest_responses" ];
> +
> +  meta = {
> +    description = "Plugin for py.test response";
> +    homepage = "https://github.com/getsentry/pytest-responses";
> +    license = "licenses.apache2";

```suggestion
    license = lib.licenses.asl20;
```
