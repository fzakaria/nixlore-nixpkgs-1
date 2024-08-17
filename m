From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sat, 17 Aug 2024 09:10:55 +0000
Message-ID: <334715.rc1720745175@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.9813b1c29df8@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.9813b1c29df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720745175
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
> @@ -83,6 +83,10 @@ buildPythonPackage rec {
>        nix-update --commit --version-regex 'langchain-text-splitters==(.*)' python3Packages.langchain-text-splitters
>        nix-update --commit --version-regex 'langchain==(.*)' python3Packages.langchain
>        nix-update --commit --version-regex 'langchain-community==(.*)' python3Packages.langchain-community
> +      nix-update --commit --version-regex 'langchain-azure-dynamic-sessions==(.*)' python3Packages.langchain-azure-dynamic-sessions
> +      nix-update --commit --version-regex 'langchain-huggingface==(.*)' python3Packages.langchain-huggingface
> +      nix-update --commit --version-regex 'langchain-mongodb==(.*)' python3Packages.langchain-mongodb
> +      nix-update --commit --version-regex 'langchain-openai==(.*)' python3Packages.langchain-openai

I don't want to add these `partners` libraries to updateScript.
Adding more libraries will make updating more difficult.
https://github.com/langchain-ai/langchain/tree/langchain-core%3D%3D0.2.33/libs
