From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-poppler: init at 0.4.1
Date: Tue, 29 Oct 2024 09:06:15 +0000
Message-ID: <351620.rc1820391136@nixpkgs.nixlore.dev>
In-Reply-To: <351620.patch.aa8854e169ac@nixpkgs.nixlore.dev>
References: <351620@nixpkgs.nixlore.dev> <351620.patch.aa8854e169ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351620#discussion_r1820391136
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-poppler/default.nix b/pkgs/development/python-modules/python-poppler/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +  ];
> +
> +  dependencies = [
> +    meson-python
> +    poppler

`poppler` is not a python dependency, so it should go to `propagatedBuildInputs`.
