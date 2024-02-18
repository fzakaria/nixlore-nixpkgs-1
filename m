From: "RoGryza" <RoGryza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 18 Feb 2024 14:57:48 +0000
Message-ID: <289760.rc1493783736@nixpkgs.nixlore.dev>
In-Reply-To: <289760@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1493783736
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django4-background-tasks/default.nix b/pkgs/development/python-modules/django4-background-tasks/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, fetchurl
> +, mock
> +, python
> +, six
> +}:
> +let
> +  # tests script. It's not included in pypi but we can't use a GitHub src because versions > 1.2.5
> +  # are not tagged.

Any recommendations on what to do here? Is this fine?
