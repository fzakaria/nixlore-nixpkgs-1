From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langchain-ollama: init at 0.2.0
Date: Sat, 21 Sep 2024 02:43:26 +0000
Message-ID: <343125.rc1769457358@nixpkgs.nixlore.dev>
In-Reply-To: <343125.rc1769454177@nixpkgs.nixlore.dev>
References: <343125@nixpkgs.nixlore.dev> <343125.rc1769454177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343125#discussion_r1769457358
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-ollama/default.nix b/pkgs/development/python-modules/langchain-ollama/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  dependencies = [
> +    langchain-core
> +    ollama
> +  ];
> +
> +  pythonImportsCheck = [ "langchain_ollama" ];
> +

*sigh* I was looking in the wrong place. Working on it.
