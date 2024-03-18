From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 21:38:32 +0000
Message-ID: <291245.rc1529318435@nixpkgs.nixlore.dev>
In-Reply-To: <291245.rc1528087389@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.rc1528087389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529318435
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, poetry-core
> +, frozendict
> +, cbor2
> +, rply
> +, pycardano
> +}:
> +
> +buildPythonPackage rec {

I don't think so, it's also a library that is imported by other python modules in this PR
