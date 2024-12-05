From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Thu, 05 Dec 2024 15:18:21 +0000
Message-ID: <338470.rc1871575686@nixpkgs.nixlore.dev>
In-Reply-To: <338470.rc1870286253@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.rc1870286253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1871575686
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

Could we put it behind a feature flag, so that the default will not be marked as insecure immediately?
