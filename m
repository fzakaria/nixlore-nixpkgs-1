From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownx: init at 4.0.7
Date: Fri, 22 Dec 2023 11:45:13 +0000
Message-ID: <275915.rc1434989099@nixpkgs.nixlore.dev>
In-Reply-To: <275915.patch.6cdf7b80ebf8@nixpkgs.nixlore.dev>
References: <275915@nixpkgs.nixlore.dev> <275915.patch.6cdf7b80ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275915#discussion_r1434989099
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-markdownx/default.nix b/pkgs/development/python-modules/django-markdownx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    django
> +    markdown
> +    pillow
> +  ];
> +
> +  # tests only executeable in vagrant

There are some examples of tests for django libraries in nixpkgs, but in fact, it is a bit tricky.
This may be more complicated.😢

> Django packages require `manage.py` and more often than not, `settings.py` files to run. This introduces a challenge for testing apps outside of a fully constructed project environment.

https://github.com/neutronX/django-markdownx/blob/1ced4688efab60f22cdff323e8010e2af8108960/docs-src/contributions.md?plain=1#L68
