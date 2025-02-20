From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.standard-mailcap: init at 3.13.0
Date: Thu, 20 Feb 2025 06:18:54 +0000
Message-ID: <365443.rc1962921717@nixpkgs.nixlore.dev>
In-Reply-To: <365443.rc1962839990@nixpkgs.nixlore.dev>
References: <365443@nixpkgs.nixlore.dev> <365443.rc1962839990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365443#discussion_r1962921717
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-mailcap/default.nix b/pkgs/development/python-modules/standard-mailcap/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sparseCheckout = [ "mailcap" ];
> +  };
> +
> +  build-system = [ setuptools ];
> +  sourceRoot = "${src.name}/mailcap";
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pythonImpotsCheck = [ "mailcap" ];

Thank you.
