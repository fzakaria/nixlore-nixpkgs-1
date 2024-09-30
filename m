From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at 1.24.1
Date: Mon, 30 Sep 2024 13:27:54 +0000
Message-ID: <343967.rc1781131105@nixpkgs.nixlore.dev>
In-Reply-To: <343967.rc1780984416@nixpkgs.nixlore.dev>
References: <343967@nixpkgs.nixlore.dev> <343967.rc1780984416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343967#discussion_r1781131105
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pythonImportsCheck = [
> +    "harlequin"
> +    "harlequin_duckdb"
> +    "harlequin_sqlite"
> +    "harlequin_vscode"
> +  ];
> +
> +  meta = {

Yes the command works fine if I do `nix run .\#harlequin -- --version`

```
➜  nix run .\#harlequin -- --version
harlequin, version 1.24.0

Installed Adapters:
  - duckdb, version 1.24.0
  - sqlite, version 1.24.0
  - postgres, version 0.4.0
  - bigquery, version 1.0.2
```
