From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyipopt: init at 1.5.0
Date: Mon, 02 Dec 2024 12:14:58 +0000
Message-ID: <349036.rc1865746825@nixpkgs.nixlore.dev>
In-Reply-To: <349036.rc1803181124@nixpkgs.nixlore.dev>
References: <349036@nixpkgs.nixlore.dev> <349036.rc1803181124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349036#discussion_r1865746825
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [
> +    cython
> +    numpy
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "cyipopt" ];
> +

Sure, it makes more sense, done, thanks.
And I still have this `python3.12-cyipopt> ================== 30 passed, 63 skipped, 1 warning in 0.31s ===================`
