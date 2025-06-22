From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trytond: 7.4.10 -> 7.6.2
Date: Sun, 22 Jun 2025 17:15:04 +0000
Message-ID: <417426.rc2160408936@nixpkgs.nixlore.dev>
In-Reply-To: <417426.patch.2f23cfb7145a@nixpkgs.nixlore.dev>
References: <417426@nixpkgs.nixlore.dev> <417426.patch.2f23cfb7145a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417426#discussion_r2160408936
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwdlib/default.nix b/pkgs/development/python-modules/pwdlib/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    bcrypt
> +  ];
> +
> +  pythonImportsCheck = [ "pwdlib" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
