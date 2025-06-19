From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Thu, 19 Jun 2025 02:52:10 +0000
Message-ID: <417209.rc2155944264@nixpkgs.nixlore.dev>
In-Reply-To: <417209.r2941336031@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev> <417209.r2941336031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#discussion_r2155944264
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-control/default.nix b/pkgs/development/python-modules/python-control/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "Python Control Systems Library";
> +    homepage = "https://github.com/python-control/python-control";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ Peter3579 ];

```suggestion
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ Peter3579 ];
```
https://github.com/NixOS/nixpkgs/issues/208242
