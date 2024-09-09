From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Mon, 09 Sep 2024 16:35:34 +0000
Message-ID: <337953.rc1750577305@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1749740865@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1749740865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1750577305
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "matrixzulipbridge"
> +  ];
> +
> +  meta = {
> +    description = "A puppeting Matrix - Zulip bridge";
> +    homepage = "https://github.com/GearKite/MatrixZulipBridge";
> +    changelog = "https://github.com/GearKite/MatrixZulipBridge/releases/tag/v${version}";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

Blame me :) His PR started with building from PyPi and I encouraged him to switch it to source code.
