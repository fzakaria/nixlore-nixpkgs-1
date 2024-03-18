From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 08:46:48 +0000
Message-ID: <291245.rc1528087389@nixpkgs.nixlore.dev>
In-Reply-To: <291245.patch.b7f2456a072c@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.patch.b7f2456a072c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1528087389
X-GitHub-Login: jnsgruk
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

Given the `mainProgram`, should this be `buildPythonApplication`?
