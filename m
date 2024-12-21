From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-youtube: 0.9.6 -> 0.9.7
Date: Sat, 21 Dec 2024 14:56:38 +0000
Message-ID: <367003.rc1894642401@nixpkgs.nixlore.dev>
In-Reply-To: <367003.patch.c35d8bd40a5f@nixpkgs.nixlore.dev>
References: <367003@nixpkgs.nixlore.dev> <367003.patch.c35d8bd40a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367003#discussion_r1894642401
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
> @@ -10,27 +10,32 @@
> [...]
> +    "requests-oauthlib"
> +  ];
> +
>    postPatch = ''
>      substituteInPlace pytest.ini \
>        --replace "--cov=pyyoutube" "" \
>        --replace "--cov-report xml" ""
>    '';

We can use `pytest-cov-stub`
