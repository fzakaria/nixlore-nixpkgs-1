From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "python3Packages.preshed: 3.0.9 -> 4.0.0"
Date: Thu, 28 Mar 2024 02:08:12 +0000
Message-ID: <299627.c2024272163@nixpkgs.nixlore.dev>
In-Reply-To: <299627@nixpkgs.nixlore.dev>
References: <299627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299627#issuecomment-2024272163
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299627` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages failed to build:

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
- python312Packages.fastai
- python312Packages.fastai.dist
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

  8 packages built:

- python311Packages.preshed
- python311Packages.preshed.dist
- python311Packages.thinc
- python311Packages.thinc.dist
- python312Packages.preshed
- python312Packages.preshed.dist
- python312Packages.thinc
- python312Packages.thinc.dist
