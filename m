From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.21 -> 0.3.28
Date: Tue, 24 Sep 2024 01:00:24 +0000
Message-ID: <343205.rc1772397862@nixpkgs.nixlore.dev>
In-Reply-To: <343205.patch.1adf6de480f4@nixpkgs.nixlore.dev>
References: <343205@nixpkgs.nixlore.dev> <343205.patch.1adf6de480f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343205#discussion_r1772397862
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colbert-ai/default.nix b/pkgs/development/python-modules/colbert-ai/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    transformers
> +    ujson
> +    torch
> +    faiss
> +  ];
> +
> +  pythonImportsCheck = [ "colbert" ];
> +

Could you enable tests?

> Make sure the tests are enabled using for example [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
