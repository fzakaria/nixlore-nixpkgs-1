From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langchain-ollama: init at 0.2.0
Date: Sat, 21 Sep 2024 02:38:25 +0000
Message-ID: <343125.rc1769456481@nixpkgs.nixlore.dev>
In-Reply-To: <343125.rc1769454177@nixpkgs.nixlore.dev>
References: <343125@nixpkgs.nixlore.dev> <343125.rc1769454177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343125#discussion_r1769456481
X-GitHub-Login: natsukium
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

How about this https://github.com/langchain-ai/langchain/tree/master/libs/partners/ollama/tests ?
