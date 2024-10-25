From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff-lsp: ruff is now a python package
Date: Fri, 25 Oct 2024 17:24:07 +0000
Message-ID: <350729.c2438398482@nixpkgs.nixlore.dev>
In-Reply-To: <350729@nixpkgs.nixlore.dev>
References: <350729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350729#issuecomment-2438398482
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't we simply patch the absolute path of the `ruff` binary [here](https://github.com/astral-sh/ruff-lsp/blob/5c30fb72a65594fcd29ad6918658cd5b417083df/ruff_lsp/server.py#L1755) instead ?

That would probably defeat the intent:
```
# prefer ruff from user's PATH, that's usually desired behavior
```
