From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretix.plugins.sepadebit: init at 2.6.0
Date: Mon, 02 Jun 2025 11:28:27 +0000
Message-ID: <413139.rc2120861453@nixpkgs.nixlore.dev>
In-Reply-To: <413139.patch.887b9f48160b@nixpkgs.nixlore.dev>
References: <413139@nixpkgs.nixlore.dev> <413139.patch.887b9f48160b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413139#discussion_r2120861453
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix b/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    django-localflavor
> +    sepaxml
> +  ];
> +
> +  doCheck = false; # no tests

https://github.com/pretix/pretix-sepadebit/blob/master/pretix_sepadebit/tests/test_payment.py
