From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sat, 11 Jan 2025 17:12:18 +0000
Message-ID: <341963.rc1912098004@nixpkgs.nixlore.dev>
In-Reply-To: <341963.rc1912097748@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.rc1912097748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1912098004
X-GitHub-Login: FliegendeWurst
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

Yes, I think it is, if you enable ALLOW_REGISTRATION

https://github.com/sissbruecker/linkding/blob/d2e8a95e3cccd58d7d08be9692a5e6ed5945b2af/siteroot/urls.py#L82-L83
