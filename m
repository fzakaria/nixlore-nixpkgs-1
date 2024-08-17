From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sat, 17 Aug 2024 08:49:43 +0000
Message-ID: <334715.rc1720742664@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.e687a395ab78@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.e687a395ab78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720742664
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pythonImportsCheck = [ "langchain_aws" ];
> +
> +  meta = {
> +    changelog = "https://github.com/langchain-ai/langchain/releases/tag/langchain-chroma==${version}";
> +    description = "Integration package connecting Chroma and LangChain";
> +    homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/chroma";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ natsukium ];

I don't mind being the maintainer, but you should be too, because you added the package.
