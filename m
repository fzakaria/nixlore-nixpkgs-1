From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Fri, 06 Dec 2024 11:13:14 +0000
Message-ID: <341963.rc1873092027@nixpkgs.nixlore.dev>
In-Reply-To: <341963.rc1872794657@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.rc1872794657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1873092027
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    python3Packages.bleach-allowlist
> +    python3Packages.django-widget-tweaks
> +    python3Packages.djangorestframework
> +    python3Packages.huey
> +    python3Packages.markdown
> +    python3Packages.mozilla-django-oidc
> +    python3Packages.python-dateutil
> +    python3Packages.waybackpy

Or actually in `dependencies`, they don't look build-related.
