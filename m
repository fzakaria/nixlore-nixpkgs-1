From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 23:10:25 +0000
Message-ID: <409878.rc3237961331@nixpkgs.nixlore.dev>
In-Reply-To: <409878.rc3237256165@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.rc3237256165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237961331
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ltree/default.nix b/pkgs/development/python-modules/django-ltree/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "django-ltree";
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mariocesar";
> +    repo = "django-ltree";
> +    tag = "v0.6";

It's resolved, please migrate to finalAttrs here.
