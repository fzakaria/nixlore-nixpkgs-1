From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 08:44:14 +0000
Message-ID: <291245.rc1528082814@nixpkgs.nixlore.dev>
In-Reply-To: <291245@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1528082814
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opshin/default.nix b/pkgs/development/python-modules/opshin/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, pluthon
> +, frozenlist2
> +, pycardano
> +, astunparse
> +, ordered-set
> +}:
> +
> +buildPythonPackage rec {

Should this be using `buildPythonApplication` instead of `buildPythonPackage`?
