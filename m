From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.djangorestframework: 3.14.0 -> 3.15.1
Date: Thu, 30 May 2024 12:10:32 +0000
Message-ID: <315187.rc1620590438@nixpkgs.nixlore.dev>
In-Reply-To: <315187.rc1616666840@nixpkgs.nixlore.dev>
References: <315187@nixpkgs.nixlore.dev> <315187.rc1616666840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315187#discussion_r1620590438
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
> @@ -1,29 +1,30 @@
> [...]
> +, inflection
> +, pythonOlder
> +, pytest-django
> +, pytest7CheckHook
> +, pytz
> +, pyyaml
> +, uritemplate
> +,

We recently reformatted all packages with `nixfmt-rfc-style`, and we'd very much like to keep that style to prevent noise caused by reformatting.
