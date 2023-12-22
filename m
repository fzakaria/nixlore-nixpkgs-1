From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownx: init at 4.0.7
Date: Fri, 22 Dec 2023 07:45:45 +0000
Message-ID: <275915.rc1434806811@nixpkgs.nixlore.dev>
In-Reply-To: <275915.patch.6cdf7b80ebf8@nixpkgs.nixlore.dev>
References: <275915@nixpkgs.nixlore.dev> <275915.patch.6cdf7b80ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275915#discussion_r1434806811
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-markdownx/default.nix b/pkgs/development/python-modules/django-markdownx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "markdownx"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Comprehensive Markdown plugin built for Django";
> +    homepage = "https://github.com/neutronX/markdownx/";

is this right homepage ? i get 404
