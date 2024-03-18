From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 21:39:39 +0000
Message-ID: <291245.rc1529319567@nixpkgs.nixlore.dev>
In-Reply-To: <291245.rc1528082814@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.rc1528082814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529319567
X-GitHub-Login: t4ccer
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

Yeah, this one probably should. I guess it also should be moved out of `python-modules` right?
