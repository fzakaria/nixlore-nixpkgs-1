From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx: re-enable cython test
Date: Fri, 03 Jan 2025 15:05:25 +0000
Message-ID: <365705.c2569367769@nixpkgs.nixlore.dev>
In-Reply-To: <365705@nixpkgs.nixlore.dev>
References: <365705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365705#issuecomment-2569367769
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OOI does this have to be cython_0? The 7.4.7 pyproject.toml [claims cython>=3.0](https://github.com/sphinx-doc/sphinx/blob/0d912c85fd3ec385432fe707f6a0678425d1e841/pyproject.toml#L98C6-L98C12), which would be normal cython, I think?
