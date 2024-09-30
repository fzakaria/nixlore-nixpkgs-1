From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at 1.24.1
Date: Mon, 30 Sep 2024 11:34:17 +0000
Message-ID: <343967.rc1780950478@nixpkgs.nixlore.dev>
In-Reply-To: <343967.patch.e6c6c55f40ff@nixpkgs.nixlore.dev>
References: <343967@nixpkgs.nixlore.dev> <343967.patch.e6c6c55f40ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343967#discussion_r1780950478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = "sqlfmt";
> +  version = "0.23.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "tconbeer";
> +    repo = "sqlfmt";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
This prevents branch/tag mismatch.
