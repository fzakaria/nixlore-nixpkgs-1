From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gower: init at 0.1.2
Date: Fri, 01 Nov 2024 07:51:44 +0000
Message-ID: <350747.rc1825550175@nixpkgs.nixlore.dev>
In-Reply-To: <350747.rc1824639269@nixpkgs.nixlore.dev>
References: <350747@nixpkgs.nixlore.dev> <350747.rc1824639269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350747#discussion_r1825550175
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "gower" ];
> +
> +  dependencies = [
> +    setuptools
> +    scipy
> +    pandas
> +  ];
> +

it does have unit tests: https://github.com/wwwjk366/gower/blob/master/tests/matrix_test.py
I don't know why pytestCheckHook does not find those
