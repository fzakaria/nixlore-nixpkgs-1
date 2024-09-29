From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fix: use pyproject.toml specified version for dooit's textual
Date: Sun, 29 Sep 2024 04:06:26 +0000
Message-ID: <344344.c2381098097@nixpkgs.nixlore.dev>
In-Reply-To: <344344@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344#issuecomment-2381098097
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes the issues users are having because the version of textual (affected package) is different in pyproject.toml of dooit's repo (0.47.0 in pyproject but 0.72.0 in nixpkgs/24.05 and 0.79.0 in nixpkgs/unstable)

 Checking runtime dependencies for dooit-2.2.0-py3-none-any.whl
       >   - textual<0.48.0,>=0.47.1 not satisfied by version 0.47.0

Seems that's not the correct [version](https://github.com/kraanzu/dooit/blob/d0a6fe20e77cbb722042d9e711b2c5d7ff931c61/pyproject.toml#L19), either.
