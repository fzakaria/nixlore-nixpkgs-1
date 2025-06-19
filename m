From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Thu, 19 Jun 2025 02:50:57 +0000
Message-ID: <417209.rc2155943294@nixpkgs.nixlore.dev>
In-Reply-To: <417209.r2941336031@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev> <417209.r2941336031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#discussion_r2155943294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-control/default.nix b/pkgs/development/python-modules/python-control/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    numpy
> +    scipy
> +    matplotlib
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
    changelog = "https://github.com/python-control/python-control/releases/tag/${src.tag}";
```
