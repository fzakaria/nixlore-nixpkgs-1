From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.django-q2: fix hiredis override (fixes #373982)
Date: Wed, 15 Jan 2025 10:17:56 +0000
Message-ID: <373988.rc1916298959@nixpkgs.nixlore.dev>
In-Reply-To: <373988.rc1916239393@nixpkgs.nixlore.dev>
References: <373988@nixpkgs.nixlore.dev> <373988.rc1916239393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373988#discussion_r1916298959
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-q2/default.nix b/pkgs/development/python-modules/django-q2/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "django-q2";
>      repo = "django-q2";
> -    rev = "refs/tags/v${version}";
> +    tag = "refs/tags/v${version}";

My bad, probably missed because nix found a match for the hash and never tried to redownload the source.
