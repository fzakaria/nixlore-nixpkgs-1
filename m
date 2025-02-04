From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langchain-tests: 0.3.8 -> 0.3.33
Date: Tue, 04 Feb 2025 14:31:13 +0000
Message-ID: <379090.rc1941285639@nixpkgs.nixlore.dev>
In-Reply-To: <379090.patch.b0c6a6a6df7a@nixpkgs.nixlore.dev>
References: <379090@nixpkgs.nixlore.dev> <379090.patch.b0c6a6a6df7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379090#discussion_r1941285639
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
> @@ -23,14 +23,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "langchain-ai";
>      repo = "langchain";
> -    tag = "langchain-tests==${version}";
> -    hash = "sha256-IZJo4EZFVKinBQdacM5xQ8ip3qTB64eqwZ9n+Z5mzWY=";
> +    tag = "langchain-core==${version}";

```suggestion
    tag = "langchain-tests==${version}";
```
