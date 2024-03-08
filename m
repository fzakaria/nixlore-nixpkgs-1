From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ago: init at 0.0.95
Date: Fri, 08 Mar 2024 01:32:24 +0000
Message-ID: <294123.rc1517054847@nixpkgs.nixlore.dev>
In-Reply-To: <294123.patch.047166e73547@nixpkgs.nixlore.dev>
References: <294123@nixpkgs.nixlore.dev> <294123.patch.047166e73547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294123#discussion_r1517054847
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ago/default.nix b/pkgs/development/python-modules/ago/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

Could you please add `pythonImportsCheck`?
