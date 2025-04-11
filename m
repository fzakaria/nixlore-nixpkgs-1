From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add onelogin and onelogin-aws-assume-role python libraries
Date: Fri, 11 Apr 2025 14:48:30 +0000
Message-ID: <397946.rc2039702254@nixpkgs.nixlore.dev>
In-Reply-To: <397946.patch.cddab19521e2@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev> <397946.patch.cddab19521e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946#discussion_r2039702254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onelogin-aws-assume-role/default.nix b/pkgs/development/python-modules/onelogin-aws-assume-role/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Assume an AWS Role and get temporary credentials using OneLogin";
> +    homepage = "https://github.com/onelogin/onelogin-python-aws-assume-role";
> +    changelog = "https://github.com/onelogin/onelogin-python-aws-assume-role/tag/${src.rev}";
> +    license = licenses.mit;
> +    maintainers = [ ];

maintainers should be set.

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
