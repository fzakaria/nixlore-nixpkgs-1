From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Mon, 07 Jul 2025 15:30:04 +0000
Message-ID: <420566.rc2190411419@nixpkgs.nixlore.dev>
In-Reply-To: <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2190411419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "pynng"
> +  ];
> +
> +  meta = {
> +    description = "Python bindings for Nanomsg Next Generation";
> +    homepage = "https://github.com/codypiersall/pynng";
> +    license = lib.licenses.mit;
> +    maintainers = with maintainers; [ afermg ];

```suggestion
    maintainers = with lib.maintainers; [ afermg ];
```
