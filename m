From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-upgrade: init at 1.22.2
Date: Sat, 23 Nov 2024 12:19:32 +0000
Message-ID: <358407.rc1855184013@nixpkgs.nixlore.dev>
In-Reply-To: <358407@nixpkgs.nixlore.dev>
References: <358407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358407#discussion_r1855184013
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-upgrade/default.nix b/pkgs/development/python-modules/django-upgrade/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = version;
> +    hash = "sha256-EelVe2OdfiKzNRXeu72WvGxNrMZrKevGoJCoUc5VbJA=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ tokenize-rt ];
> +

Could you enable `pythonImportsCheck`?
