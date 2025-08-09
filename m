From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cibuildwheel: init at 4.2.0
Date: Sat, 09 Aug 2025 19:11:16 +0000
Message-ID: <423815.rc2264932238@nixpkgs.nixlore.dev>
In-Reply-To: <423815.rc2263810642@nixpkgs.nixlore.dev>
References: <423815@nixpkgs.nixlore.dev> <423815.rc2263810642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423815#discussion_r2264932238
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

now that you mention it, I saw the treewide PR about removing indefinite articles earlier. This is the "official" project description (from their github repo) though; does the rule still apply?
