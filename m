From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kde-material-you-colors: init at 1.9.3
Date: Thu, 22 Aug 2024 14:37:19 +0000
Message-ID: <328834.rc1727186032@nixpkgs.nixlore.dev>
In-Reply-To: <328834.patch.c74138d2164a@nixpkgs.nixlore.dev>
References: <328834@nixpkgs.nixlore.dev> <328834.patch.c74138d2164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328834#discussion_r1727186032
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kde-material-you-colors/default.nix b/pkgs/development/python-modules/kde-material-you-colors/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    dbus-python
> +    numpy
> +    pillow
> +    materialyoucolor
> +  ];
> +

Could you enable tests?
