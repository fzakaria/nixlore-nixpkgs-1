From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fertilizer: init at 0.3.0
Date: Wed, 25 Dec 2024 03:53:42 +0000
Message-ID: <366988.rc1897082492@nixpkgs.nixlore.dev>
In-Reply-To: <366988.patch.3fde601cf079@nixpkgs.nixlore.dev>
References: <366988@nixpkgs.nixlore.dev> <366988.patch.3fde601cf079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366988#discussion_r1897082492
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    bencoder
> +    colorama
> +    flask
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "fertilizer" ];
> +

Tests? (Either set `doCheck = false;` if there are no tests/if tests can't be run, or add say `pytestCheckHook` to `nativeCheckInputs`)
