From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langchain-tests: 0.3.8 -> 0.3.33
Date: Wed, 05 Feb 2025 19:03:51 +0000
Message-ID: <379090.rc1943520487@nixpkgs.nixlore.dev>
In-Reply-To: <379090.rc1941285639@nixpkgs.nixlore.dev>
References: <379090@nixpkgs.nixlore.dev> <379090.rc1941285639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379090#discussion_r1943520487
X-GitHub-Login: misuzu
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

Please open the new PR fixing this update behaviour
