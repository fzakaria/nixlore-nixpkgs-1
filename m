From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecov-cli: init at 9.1.1
Date: Mon, 09 Dec 2024 16:35:04 +0000
Message-ID: <358490.rc1876305975@nixpkgs.nixlore.dev>
In-Reply-To: <358490.patch.1182f0c3e2d9@nixpkgs.nixlore.dev>
References: <358490@nixpkgs.nixlore.dev> <358490.patch.1182f0c3e2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358490#discussion_r1876305975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/test-results-parser/default.nix b/pkgs/development/python-modules/test-results-parser/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    maturinBuildHook
> +  ];
> +
> +  pythonImpotsCheck = [
> +    "test_results_parser"
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [

```suggestion
  nativeCheckInputs = [
```
