From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Mon, 02 Jun 2025 06:12:56 +0000
Message-ID: <409007.rc2120155465@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2120155465
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  pythonImportsCheck = [ "tree_sitter_sql" ];
> +
> +  meta = with lib; {
> +    description = "sql grammar for tree-sitter";
> +    homepage = "https://github.com/DerekStride/tree-sitter-sql";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ doronbehar ];

I see you added someone else than you here, is it ok for @doronbehar ?
