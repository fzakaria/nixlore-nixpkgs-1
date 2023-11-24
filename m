From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e3-core: init at 22.3.1
Date: Fri, 24 Nov 2023 23:14:07 +0000
Message-ID: <267758.rc1404673154@nixpkgs.nixlore.dev>
In-Reply-To: <267758.rc1404656776@nixpkgs.nixlore.dev>
References: <267758@nixpkgs.nixlore.dev> <267758.rc1404656776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267758#discussion_r1404673154
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, psutil
> +, pytest
> +, pytest-socket
> +, python-dateutil
> +, pyyaml
> +, requests
> +, requests-toolbelt
> +, stdenv

`stdenv.isLinux` is used, but I believe everything else is addressed - Thanks so much!
