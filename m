From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.djangorestframework: 3.14.0 -> 3.15.1
Date: Tue, 28 May 2024 06:32:27 +0000
Message-ID: <315187.rc1616666840@nixpkgs.nixlore.dev>
In-Reply-To: <315187.patch.b56c60cdd600@nixpkgs.nixlore.dev>
References: <315187@nixpkgs.nixlore.dev> <315187.patch.b56c60cdd600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315187#discussion_r1616666840
X-GitHub-Login: matthiasbeyer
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

This diff has nothing to do with the version update commit, please split it to another commit.
