From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmsdials: init at 1.2.0
Date: Thu, 18 Jul 2024 20:25:58 +0000
Message-ID: <326255.rc1683440824@nixpkgs.nixlore.dev>
In-Reply-To: <326255.rc1673738406@nixpkgs.nixlore.dev>
References: <326255@nixpkgs.nixlore.dev> <326255.rc1673738406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326255#discussion_r1683440824
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsdials/default.nix b/pkgs/development/python-modules/cmsdials/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pythonRelaxDepsHook
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pydantic_1

Addressed using `relaxPythonDeps`.
