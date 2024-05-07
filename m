From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{pathlib-abc,weasel}: {revert, relax deps}
Date: Tue, 07 May 2024 05:15:08 +0000
Message-ID: <309741.c2097461900@nixpkgs.nixlore.dev>
In-Reply-To: <309741@nixpkgs.nixlore.dev>
References: <309741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309741#issuecomment-2097461900
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures due to python3.12-smart-open-7.0.4 failing: https://hydra.nixos.org/build/258346134

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python312Packages.pathy
- python312Packages.pathy.dist
- python312Packages.weasel
- python312Packages.weasel.dist

  20 packages built:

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
- python311Packages.weasel
- python311Packages.weasel.dist
- python312Packages.pathlib-abc
- python312Packages.pathlib-abc.dist
