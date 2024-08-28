From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 28 Aug 2024 15:40:34 +0000
Message-ID: <337953.rc1734915925@nixpkgs.nixlore.dev>
In-Reply-To: <337953.r2266653621@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.r2266653621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1734915925
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A puppeting Matrix - Zulip bridge";
> +    homepage = "https://github.com/GearKite/MatrixZulipBridge";
> +    changelog = "https://github.com/GearKite/MatrixZulipBridge/releases/";
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ robertrichter ];

```suggestion
    license = lib.licenses.agpl3;
    maintainers = with lib.maintainers; [ robertrichter ];
```

https://github.com/NixOS/nixpkgs/issues/208242
