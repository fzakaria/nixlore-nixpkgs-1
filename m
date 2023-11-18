From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.1.5 -> 0.1.6
Date: Sat, 18 Nov 2023 15:10:25 +0000
Message-ID: <268170.c1817533658@nixpkgs.nixlore.dev>
In-Reply-To: <268170@nixpkgs.nixlore.dev>
References: <268170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268170#issuecomment-1817533658
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268170` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.pydantic-settings
- python310Packages.pydantic-settings.dist
- python311Packages.pydantic-settings
- python311Packages.pydantic-settings.dist

  24 packages failed to build:

- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.spacy
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist

  21 packages built:

- emacsPackages.lsp-bridge
- nbqa
- nbqa.dist
- python310Packages.pytest-examples
- python310Packages.pytest-examples.dist
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-ruff.dist
- python310Packages.weasel
- python310Packages.weasel.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.weasel
- python311Packages.weasel.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

Failure is on python31{0,1}Packages.blis, unrelated to this PR
