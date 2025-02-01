From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailrise: init at 1.4.0
Date: Sat, 01 Feb 2025 19:47:47 +0000
Message-ID: <378359.rc1938334476@nixpkgs.nixlore.dev>
In-Reply-To: <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
References: <378359@nixpkgs.nixlore.dev> <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378359#discussion_r1938334476
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailrise/default.nix b/pkgs/development/python-modules/mailrise/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = version;
> +    hash = "sha256-QgeGDQeSsfvopgBgQQsWrx036SX1FhE67LI8M8rJM/Q=";
> +  };
> +  meta = {
> +    description = "SMTP gateway for Apprise notifications";
> +    homepage = "https://github.com/YoRyan/mailrise";
> +    changelog = "https://github.com/YoRyan/mailrise/blob/main/CHANGELOG.rst";
> +    license = lib.licenses.mit;

This package needs a maintainer before being merged.
