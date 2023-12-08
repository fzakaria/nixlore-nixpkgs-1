From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai-triton: 2.0.0 -> 2.1.0
Date: Fri, 08 Dec 2023 21:48:38 +0000
Message-ID: <272364.c1847884507@nixpkgs.nixlore.dev>
In-Reply-To: <272364@nixpkgs.nixlore.dev>
References: <272364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272364#issuecomment-1847884507
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's strange. Because it's not doing `substituteInPlace` in `python/triton/compiler.py` but in `python/triton/compiler.py`. It's not even touching `python/triton/compiler.py`.

See https://github.com/NixOS/nixpkgs/blob/c7e6b33cb595d4742fb42bb04db40abca13ac153/pkgs/development/python-modules/openai-triton/default.nix#L99-L103

Need to change it to ``python/triton/common/build.py``. Recheck https://github.com/NixOS/nixpkgs/pull/272433/files please.
