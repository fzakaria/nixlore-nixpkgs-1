From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.normality: adopt, 2.2.5 -> 2.5.0
Date: Fri, 10 May 2024 01:46:39 +0000
Message-ID: <310472.rc1596161003@nixpkgs.nixlore.dev>
In-Reply-To: <310472.patch.31ebe4c9c4d0@nixpkgs.nixlore.dev>
References: <310472@nixpkgs.nixlore.dev> <310472.patch.31ebe4c9c4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310472#discussion_r1596161003
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/normality/default.nix b/pkgs/development/python-modules/normality/default.nix
> @@ -1,43 +1,48 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "pudo";
>      repo = "normality";
>      rev = version;
> -    sha256 = "n8Ycm5DeFItmMJTolazZKGIyN7CTg2ajDCwi/UqzVe8=";
> +    sha256 = "sha256-cGQpNhUqlT2B9wKDoDeDmyCNQLwWR7rTCLxnPHhMR0w=";

```suggestion
    hash = "sha256-cGQpNhUqlT2B9wKDoDeDmyCNQLwWR7rTCLxnPHhMR0w=";
```
