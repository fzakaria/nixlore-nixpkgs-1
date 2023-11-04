From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.1.3 -> 0.1.4
Date: Sat, 04 Nov 2023 03:02:44 +0000
Message-ID: <265331.c1793317667@nixpkgs.nixlore.dev>
In-Reply-To: <265331@nixpkgs.nixlore.dev>
References: <265331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265331#issuecomment-1793317667
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265331` at be5ef7a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.pydantic-settings <https://gist.github.com/natsukium/98d03e5e7bc52161cd5745c6e8690de8>
- python311Packages.pydantic-settings <https://gist.github.com/natsukium/2d972ca45f12fc457b3c7cdf48a04b66>

  25 packages built successfully:

- emacsPackages.lsp-bridge
- nbqa
- python310Packages.fastai
- python310Packages.pytest-examples
- python310Packages.python-lsp-ruff
- python310Packages.spacy
- python310Packages.spacy-lookups-data
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.textnets
- python310Packages.weasel
- python311Packages.fastai
- python311Packages.pytest-examples
- python311Packages.python-lsp-ruff
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.weasel
- ruff
- ruff-lsp
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

--------

Result of `nixpkgs-review pr 265331` at be5ef7a8 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- emacsPackages.lsp-bridge
- python310Packages.pydantic-settings <https://gist.github.com/natsukium/dd4311d9a69e69694e34769669656433>
- python310Packages.textnets <https://gist.github.com/natsukium/cc9eb8efc2685745dfe22065b6bf80e4>
- python311Packages.pydantic-settings <https://gist.github.com/natsukium/31ece54721515862f48a7d7b257a5922>
- python311Packages.textnets <https://gist.github.com/natsukium/d1acd997f44fa3dd2d6486a5dd5236d1>

  19 packages built successfully:

- nbqa
- python310Packages.fastai
- python310Packages.pytest-examples
- python310Packages.python-lsp-ruff
- python310Packages.spacy
- python310Packages.spacy-lookups-data
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.weasel
- python311Packages.fastai
- python311Packages.pytest-examples
- python311Packages.python-lsp-ruff
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.weasel
- ruff
- ruff-lsp
