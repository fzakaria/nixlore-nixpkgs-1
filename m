From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.llama-index-readers-file: fix build
Date: Fri, 07 Feb 2025 13:44:25 +0000
Message-ID: <380075.c2642986564@nixpkgs.nixlore.dev>
In-Reply-To: <380075@nixpkgs.nixlore.dev>
References: <380075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380075#issuecomment-2642986564
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64 this packages fails because of blis dependency failing

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380075`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 4 packages built:

- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index.dist

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380075`

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :x: 4 packages failed to build:

- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
