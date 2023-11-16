From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.textual-dev: init at 1.2.1
Date: Thu, 16 Nov 2023 05:05:49 +0000
Message-ID: <267542.rc1395154503@nixpkgs.nixlore.dev>
In-Reply-To: <267542.patch.f6df515b34b2@nixpkgs.nixlore.dev>
References: <267542@nixpkgs.nixlore.dev> <267542.patch.f6df515b34b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267542#discussion_r1395154503
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
> +    click
> +    msgpack
> +    textual
> +    typing-extensions
> +  ];
> +

Could you please enable tests with pytestCheckHook?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
