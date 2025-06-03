From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 03 Jun 2025 10:58:15 +0000
Message-ID: <409007.rc2123457379@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2123457379
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonImportsCheck = [ "tree_sitter_sql" ];
> +
> +  meta = with lib; {
> +    description = "sql grammar for tree-sitter";
> +    homepage = "https://github.com/DerekStride/tree-sitter-sql";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pcboy ];
> +  };

```suggestion
  meta = {
    description = "sql grammar for tree-sitter";
    homepage = "https://github.com/DerekStride/tree-sitter-sql";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ pcboy ];
  };
```
