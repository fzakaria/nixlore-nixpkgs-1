From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pathy: 0.10.2 -> 0.10.3
Date: Mon, 23 Oct 2023 12:58:41 +0000
Message-ID: <262883.c1775137912@nixpkgs.nixlore.dev>
In-Reply-To: <262883@nixpkgs.nixlore.dev>
References: <262883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262883#issuecomment-1775137912
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Textacy stuff seems already broken in trunk, otherwise lgtm

Result of `nixpkgs-review pr 262883` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist

  26 packages built:

- pentestgpt
- pentestgpt.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.pathy
- python310Packages.pathy.dist
- python310Packages.spacy
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.langchain
- python311Packages.langchain.dist
- python311Packages.pathy
- python311Packages.pathy.dist
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
