From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Wed, 04 Dec 2024 21:12:30 +0000
Message-ID: <338470.rc1870286253@nixpkgs.nixlore.dev>
In-Reply-To: <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1870286253
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      pango
> +      cairo
> +      gdk-pixbuf
> +      gtk2-x11
> +      libz
> +      libcap
> +      libsecret
> +      openssl_1_1

openssl_1_1 is marked as insecure, thus the package is marked as broken.

Can we change that?
