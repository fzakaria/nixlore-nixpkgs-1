From: "lukasMeKo" <lukasMeKo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Mon, 16 Jun 2025 19:40:13 +0000
Message-ID: <416733.rc2150730488@nixpkgs.nixlore.dev>
In-Reply-To: <416733.rc2150436923@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.rc2150436923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2150730488
X-GitHub-Login: lukasMeKo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-UhpE9QXChqKLBqutpQ2Y6neo/ULlJGNojf9DCYJfQMU=";
> +  };
> +
> +  patches = [
> +    # Add missing arginfo to supress the warning
> +    # https://github.com/systemd/php-systemd/issues/9
> +    (fetchpatch {
> +      url = "https://github.com/systemd/php-systemd/pull/8/commits/0f25ec9aab7747e85445a48213020ea6adda3658.diff";

ups, actually tried it, but used commit**s**, thanks for pointing out.
