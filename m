From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langchain-mongodb: 0.1.8 -> 0.2.35
Date: Sun, 01 Sep 2024 03:20:49 +0000
Message-ID: <337981.rc1739965624@nixpkgs.nixlore.dev>
In-Reply-To: <337981.patch.3a7f20b94c2b@nixpkgs.nixlore.dev>
References: <337981@nixpkgs.nixlore.dev> <337981.patch.3a7f20b94c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337981#discussion_r1739965624
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
> @@ -22,16 +22,16 @@
> [...]
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "langchain-ai";
>      repo = "langchain";
> -    rev = "refs/tags/langchain-mongodb==${version}";
> -    hash = "sha256-fjSvn9O/CrKBexcwuILXFR7AGx/tZtGDWjA0L6XV4Hk=";
> +    rev = "refs/tags/langchain-core==${version}";

```suggestion
    rev = "refs/tags/langchain-mongodb==${version}";
```
