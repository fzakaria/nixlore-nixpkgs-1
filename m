From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dask-expr: fix hash
Date: Mon, 30 Dec 2024 08:01:43 +0000
Message-ID: <369293.c2565143012@nixpkgs.nixlore.dev>
In-Reply-To: <369293@nixpkgs.nixlore.dev>
References: <369293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369293#issuecomment-2565143012
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369293`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- private-gpt
- python312Packages.private-gpt

  :x: 10 packages failed to build:

- python312Packages.dask-ml
- python312Packages.gradio <https://gist.github.com/natsukium/57d369410fab0b9130a63d03b3c608e5>
- python313Packages.altair
- python313Packages.great-expectations
- python313Packages.marimo
- python313Packages.narwhals
- python313Packages.skops
- python313Packages.streamlit
- python313Packages.streamz
- python313Packages.vega

  :white_check_mark: 11 packages built:

- marimo (python312Packages.marimo)
- python312Packages.altair
- python312Packages.dask-expr
- python312Packages.great-expectations
- python312Packages.narwhals
- python312Packages.skops
- streamlit (python312Packages.streamlit)
- python312Packages.streamz
- python312Packages.txtai
- python312Packages.vega
- python313Packages.dask-expr

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- private-gpt
- python312Packages.private-gpt

  :x: 11 packages failed to build:

- python312Packages.dask-ml
- python312Packages.gradio <https://gist.github.com/natsukium/c6141842be0e9eec0070d2c0f4ae1a30>
- python312Packages.txtai <https://gist.github.com/natsukium/d587e148deee8b578c0cb544a0c31a1b>
- python313Packages.altair
- python313Packages.great-expectations
- python313Packages.marimo
- python313Packages.narwhals
- python313Packages.skops
- python313Packages.streamlit
- python313Packages.streamz
- python313Packages.vega

  :white_check_mark: 10 packages built:

- marimo (python312Packages.marimo)
- python312Packages.altair
- python312Packages.dask-expr
- python312Packages.great-expectations
- python312Packages.narwhals
- python312Packages.skops
- streamlit (python312Packages.streamlit)
- python312Packages.streamz
- python312Packages.vega
- python313Packages.dask-expr

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- private-gpt
- python312Packages.private-gpt
- python312Packages.txtai

  :x: 11 packages failed to build:

- python312Packages.dask-ml
- python312Packages.gradio
- python312Packages.streamz <https://gist.github.com/natsukium/7d0331302e386390d2022176de85bc01>
- python313Packages.altair
- python313Packages.great-expectations
- python313Packages.marimo
- python313Packages.narwhals
- python313Packages.skops
- python313Packages.streamlit
- python313Packages.streamz
- python313Packages.vega

  :white_check_mark: 9 packages built:

- marimo (python312Packages.marimo)
- python312Packages.altair
- python312Packages.dask-expr
- python312Packages.great-expectations
- python312Packages.narwhals
- python312Packages.skops
- streamlit (python312Packages.streamlit)
- python312Packages.vega
- python313Packages.dask-expr

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- private-gpt
- python312Packages.private-gpt

  :x: 12 packages failed to build:

- python312Packages.dask-ml
- python312Packages.gradio <https://gist.github.com/natsukium/9e1afbbcb4237c4b2ca93bb797b2867a>
- python312Packages.streamz <https://gist.github.com/natsukium/ec94e0b1eff3254a3da44f0d21cef1cf>
- python312Packages.txtai
- python313Packages.altair
- python313Packages.great-expectations
- python313Packages.marimo
- python313Packages.narwhals
- python313Packages.skops
- python313Packages.streamlit
- python313Packages.streamz
- python313Packages.vega

  :white_check_mark: 9 packages built:

- marimo (python312Packages.marimo)
- python312Packages.altair
- python312Packages.dask-expr
- python312Packages.great-expectations
- python312Packages.narwhals
- python312Packages.skops
- streamlit (python312Packages.streamlit)
- python312Packages.vega
- python313Packages.dask-expr
