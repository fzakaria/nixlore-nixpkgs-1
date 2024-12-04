From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Wed, 04 Dec 2024 22:03:56 +0000
Message-ID: <338470.rc1870341593@nixpkgs.nixlore.dev>
In-Reply-To: <338470.rc1870286253@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.rc1870286253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1870341593
X-GitHub-Login: nezia1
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

Very unlikely. A lot of packages using `openssl_1_1` usually hard depend on it, which from my understanding and testing is also the case with `bolt-launcher`. I'd love to find a better solution but I think this might unfortunately be an issue with every package that depends on it.
