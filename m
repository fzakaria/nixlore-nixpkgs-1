From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Fri, 19 Jul 2024 09:25:06 +0000
Message-ID: <326978.rc1684107318@nixpkgs.nixlore.dev>
In-Reply-To: <326978.patch.d6572b7c222a@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev> <326978.patch.d6572b7c222a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1684107318
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpylist2/default.nix b/pkgs/development/python-modules/bpylist2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  patches = [ ./pylint-fix.patch ];
> +
> +  pythonImportsCheck = [ "bpylist2" ];
> +  nativeCheckInputs = [
> +    pytest-pylint
> +    pytest-pycodestyle

```suggestion
```
We don't want to check code format in Nixpkgs.
