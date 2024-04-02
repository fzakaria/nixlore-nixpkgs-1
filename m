From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.stack-data: 0.2.0 -> 0.6.3
Date: Tue, 02 Apr 2024 09:59:30 +0000
Message-ID: <300816.rc1547536879@nixpkgs.nixlore.dev>
In-Reply-To: <300816.rc1547499063@nixpkgs.nixlore.dev>
References: <300816@nixpkgs.nixlore.dev> <300816.rc1547499063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300816#discussion_r1547536879
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stack-data/default.nix b/pkgs/development/python-modules/stack-data/default.nix
> @@ -1,55 +1,43 @@
> [...]
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.setuptools-scm
> +    python3.pkgs.wheel
> +  ];
> +
> +  nativeCheckInputs = with pythonPackages; [
> +    cython_3

I've checked and it's only a build requirement for tests :)
