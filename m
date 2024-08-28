From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 28 Aug 2024 20:58:14 +0000
Message-ID: <337953.rc1735283055@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1735278683@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1735278683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1735283055
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = lib.fakeSha256;
> +  };
> +
> +  meta = {
> +    description = "A puppeting Matrix - Zulip bridge";
> +    homepage = "https://github.com/GearKite/MatrixZulipBridge";
> +    changelog = "https://github.com/GearKite/MatrixZulipBridge/releases/";
> +    license = lib.licenses.agpl3;

You also need to add an entry to `pkgs/top-level/python-packages.nix` before this will build.
