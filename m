From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isort on Python 3.12
Date: Fri, 15 Mar 2024 18:36:43 +0000
Message-ID: <296222.c2000239739@nixpkgs.nixlore.dev>
In-Reply-To: <296222@nixpkgs.nixlore.dev>
References: <296222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296222#issuecomment-2000239739
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who is looking for a solution: pydocstyle was deprecated in favor of [ruff](https://github.com/astral-sh/ruff), so I think migrate from isort/black/others to ruff (which is drop-in solution) is fair.

https://github.com/astral-sh/ruff#usage

TLDR:
`ruff check` - flake8
`ruff format` - black
`ruff check --select I --fix` - [isort](https://github.com/astral-sh/ruff/issues/8926)
