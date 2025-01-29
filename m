From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: disable tesseract support
Date: Wed, 29 Jan 2025 21:15:29 +0000
Message-ID: <369368.c2622869229@nixpkgs.nixlore.dev>
In-Reply-To: <369368@nixpkgs.nixlore.dev>
References: <369368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369368#issuecomment-2622869229
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369368 --checkout commit`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k2pdfopt

---

This report looks good. Somehow without the `--checkout commit`, I cannot build `mupdf` locally, but hat seems unrelated.
`mupdf` by itself builds fine on `master`, as well as in hydra: https://hydra.nixos.org/build/285863431
