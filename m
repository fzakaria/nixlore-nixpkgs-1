From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.drf-extra-fields: add pytz dependency
Date: Fri, 28 Feb 2025 17:13:29 +0000
Message-ID: <385255.rc1975753695@nixpkgs.nixlore.dev>
In-Reply-To: <385255.patch.2416555900cd@nixpkgs.nixlore.dev>
References: <385255@nixpkgs.nixlore.dev> <385255.patch.2416555900cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385255#discussion_r1975753695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-extra-fields/default.nix b/pkgs/development/python-modules/drf-extra-fields/default.nix
> @@ -31,6 +32,7 @@ buildPythonPackage rec {
>      django
>      djangorestframework
>      filetype
> +    pytz

Isn't that a test only dependency? https://github.com/search?q=repo%3AHipo%2Fdrf-extra-fields%20pytz&type=code
