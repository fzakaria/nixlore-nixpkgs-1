From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 22 May 2025 16:40:22 +0000
Message-ID: <409813.rc2102988304@nixpkgs.nixlore.dev>
In-Reply-To: <409813.patch.9fcf26cd2d72@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev> <409813.patch.9fcf26cd2d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#discussion_r2102988304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix b/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-django
> +  ];
> +
> +  meta = {
> +    description = "Django Ninja extension for cursor-based pagination";
> +    homepage = "https://pypi.org/project/django-ninja-cursor-pagination";

Can we link GitHub instead? We'll usually find more information there
