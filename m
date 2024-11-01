From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit-po-hooks: init at 1.7.3
Date: Fri, 01 Nov 2024 11:55:58 +0000
Message-ID: <295568.rc1825739090@nixpkgs.nixlore.dev>
In-Reply-To: <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
References: <295568@nixpkgs.nixlore.dev> <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295568#discussion_r1825739090
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-po-hooks/default.nix b/pkgs/development/python-modules/pre-commit-po-hooks/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "pre_commit_po_hooks"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Hooks for pre-commit useful working with PO files";
> +    homepage = "https://github.com/mondeja/pre-commit-po-hooks";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ yajo ];

```suggestion
  meta = {
    description = "Hooks for pre-commit useful working with PO files";
    homepage = "https://github.com/mondeja/pre-commit-po-hooks";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ yajo ];
```
