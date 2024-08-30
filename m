From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Fri, 30 Aug 2024 19:29:48 +0000
Message-ID: <337953.rc1739308392@nixpkgs.nixlore.dev>
In-Reply-To: <337953.r2273354938@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.r2273354938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1739308392
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  meta = {
> +    description = "A puppeting Matrix - Zulip bridge";
> +    homepage = "https://github.com/GearKite/MatrixZulipBridge";
> +    changelog = "https://github.com/GearKite/MatrixZulipBridge/releases/tag/v${version}";
> +    sourceProvenance = lib.sourceTypes.binaryBytecode;
> +    license = lib.licenses.agpl3;

```suggestion
    license = lib.licenses.agpl3Only;
```
