From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownx: init at 4.0.7
Date: Fri, 22 Dec 2023 11:48:31 +0000
Message-ID: <275915.rc1434991181@nixpkgs.nixlore.dev>
In-Reply-To: <275915.rc1434982953@nixpkgs.nixlore.dev>
References: <275915@nixpkgs.nixlore.dev> <275915.rc1434982953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275915#discussion_r1434991181
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-markdownx/default.nix b/pkgs/development/python-modules/django-markdownx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-FZPUlogVd3FMGeH1vfKHA3tXVps0ET+UCQJflpiV2lE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "install_requires=get_requirements()," ""
> +  '';

it is trying to install dependencies via pip
