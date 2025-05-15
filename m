From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-tippy: init at 0.4.3
Date: Thu, 15 May 2025 07:27:30 +0000
Message-ID: <406963.rc2090479222@nixpkgs.nixlore.dev>
In-Reply-To: <406963.rc2089884995@nixpkgs.nixlore.dev>
References: <406963@nixpkgs.nixlore.dev> <406963.rc2089884995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406963#discussion_r2090479222
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-tippy/default.nix b/pkgs/development/python-modules/sphinx-tippy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  dependencies = [
> +    beautifulsoup4
> +    jinja2
> +    requests
> +    sphinx
> +  ];
> +

There's only one test, that is currently broken, unfortunately…
