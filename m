From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcipy: init at 0.6.0
Date: Sat, 09 Nov 2024 23:58:59 +0000
Message-ID: <341906.rc1835549633@nixpkgs.nixlore.dev>
In-Reply-To: <341906.rc1829545267@nixpkgs.nixlore.dev>
References: <341906@nixpkgs.nixlore.dev> <341906.rc1829545267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341906#discussion_r1835549633
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcipy/default.nix b/pkgs/development/python-modules/hcipy/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "hcipy" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest
> +    pytest-cov

I have adjusted the dependency.
