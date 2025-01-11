From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sat, 11 Jan 2025 17:10:31 +0000
Message-ID: <341963.rc1912097748@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1912097748
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    python3Packages.certifi
> +    python3Packages.cffi
> +    python3Packages.charset-normalizer
> +    python3Packages.click
> +    python3Packages.confusable-homoglyphs
> +    python3Packages.cryptography
> +    python3Packages.django
> +    # python3Packages.django-registration # Not in nixpkgs

This looks like it's [optional](https://github.com/search?q=repo%3Asissbruecker%2Flinkding+django_registration&type=code), depending on `settings.ALLOW_REGISTRATION`. I'll try to package it.
