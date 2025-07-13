From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{u,v,w,x,y,z}*: migrate to pyproject = true
Date: Sun, 13 Jul 2025 18:41:23 +0000
Message-ID: <424841.c3067235677@nixpkgs.nixlore.dev>
In-Reply-To: <424841@nixpkgs.nixlore.dev>
References: <424841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424841#issuecomment-3067235677
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read the docs as consensus on `pyproject = true` is already there. Is there an open issue / discussion about it anywhere?

I believe mweinelt prefers `format = "pyproject";`, because there will be other legitimate values even post-migration, like `format = "wheel";`. (Personally I think the difference is so trivial and the treewide to convert between the two so easy that I can’t comprehend why anyone would pick the nit.)
