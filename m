From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownx: init at 4.0.7
Date: Fri, 22 Dec 2023 11:50:10 +0000
Message-ID: <275915.rc1434992168@nixpkgs.nixlore.dev>
In-Reply-To: <275915.rc1434989099@nixpkgs.nixlore.dev>
References: <275915@nixpkgs.nixlore.dev> <275915.rc1434989099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275915#discussion_r1434992168
X-GitHub-Login: DerDennisOP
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

this is probably not going to work out, since the tests require docker or vegrant
