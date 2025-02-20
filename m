From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.coiled: init at 1.79.2
Date: Thu, 20 Feb 2025 11:31:46 +0000
Message-ID: <383626.rc1963402273@nixpkgs.nixlore.dev>
In-Reply-To: <383626.patch.a6ea58f22e9e@nixpkgs.nixlore.dev>
References: <383626@nixpkgs.nixlore.dev> <383626.patch.a6ea58f22e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383626#discussion_r1963402273
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gilknocker/default.nix b/pkgs/development/python-modules/gilknocker/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    numpy
> +    pytestCheckHook
> +    pytest-benchmark
> +    pytest-rerunfailures
> +  ];
> +
> +  meta = {
> +    description = "Knock on the Python GIL, determine how busy it is.";

Thanks @nayeko !

I have updated it.
