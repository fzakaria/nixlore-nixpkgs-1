From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Wed, 25 Jun 2025 07:26:14 +0000
Message-ID: <419494.rc2165999092@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.2be4bce69207@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.2be4bce69207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2165999092
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsym/default.nix b/pkgs/by-name/ds/dsym/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel
> +  ];
> +
> +  pythonImportsCheck = [
> +    "dsym"
> +  ];
> +

```suggestion

passthru.updateScript = nix-update-script { };

```
