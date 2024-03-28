From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "python311Packages.pathlib-abc: 0.1.1 -> 0.2.0"
Date: Thu, 28 Mar 2024 17:15:00 +0000
Message-ID: <299791.c2025725598@nixpkgs.nixlore.dev>
In-Reply-To: <299791@nixpkgs.nixlore.dev>
References: <299791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299791#issuecomment-2025725598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299791` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.pathy
- python312Packages.pathy.dist
- python312Packages.spacy
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist

  18 packages built:

- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.pathlib-abc
- python311Packages.pathlib-abc.dist
- python311Packages.pathy
- python311Packages.pathy.dist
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
- python312Packages.pathlib-abc
- python312Packages.pathlib-abc.dist
