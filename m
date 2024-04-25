From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 19:59:12 +0000
Message-ID: <304943.rc1580056018@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.dabbfeabc346@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.dabbfeabc346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580056018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    coverage

We don't want to collect coverage as it slows down the tests and we have no use for it
