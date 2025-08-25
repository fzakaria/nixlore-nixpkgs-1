From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cibuildwheel: init at 4.2.0
Date: Mon, 25 Aug 2025 08:48:55 +0000
Message-ID: <423815.rc2297498969@nixpkgs.nixlore.dev>
In-Reply-To: <423815.rc2263810642@nixpkgs.nixlore.dev>
References: <423815@nixpkgs.nixlore.dev> <423815.rc2263810642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423815#discussion_r2297498969
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dependency-groups/default.nix b/pkgs/development/python-modules/dependency-groups/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    packaging
> +  ] ++ lib.optional (pythonOlder "3.11") tomli;
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "dependency_groups" ];
> +
> +  meta = {
> +    description = "A standalone implementation of PEP 735 Dependency Groups";

reviewing account is gone + package was added in another PR, I'll mark this as resolved I guess
