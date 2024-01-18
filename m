From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogmouth: add missing `xdg` dependency
Date: Thu, 18 Jan 2024 21:00:27 +0000
Message-ID: <281861.c1899196526@nixpkgs.nixlore.dev>
In-Reply-To: <281861@nixpkgs.nixlore.dev>
References: <281861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281861#issuecomment-1899196526
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naively `ripgrep`-ing the source of frogmouth only reveals four hits for me. The two that are already being patched and `pyproject.toml` and `poetry.lock`.
