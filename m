From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 03 Dec 2024 22:10:07 +0000
Message-ID: <360310.rc1868430983@nixpkgs.nixlore.dev>
In-Reply-To: <360310.patch.61d332d984b5@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.patch.61d332d984b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1868430983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  pythonImportsCheck = [ "binsync" ];
> +
> +  meta = {
> +    description = "A reversing plugin for cross-decompiler collaboration, built on git";
> +    homepage = "https://github.com/binsync/binsync";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ ];

New packages need a maintainer.
```suggestion
    maintainers = with lib.maintainers; [ ];
```
