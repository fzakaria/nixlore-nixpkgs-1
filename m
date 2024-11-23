From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.striprtf: 0.0.26 -> 0.0.28
Date: Sat, 23 Nov 2024 16:29:09 +0000
Message-ID: <354799.c2495531067@nixpkgs.nixlore.dev>
In-Reply-To: <354799@nixpkgs.nixlore.dev>
References: <354799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354799#issuecomment-2495531067
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354799`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- private-gpt
- python311Packages.llama-index
- python311Packages.llama-index-readers-file <https://gist.github.com/natsukium/65b4fd9925ce7f115fe6fb3bb5f0860e>
- python311Packages.llama-index-readers-s3
- python311Packages.private-gpt
- python312Packages.llama-index
- python312Packages.llama-index-readers-file <https://gist.github.com/natsukium/f1cdf7962239f60f3076dac7887a5539>
- python312Packages.llama-index-readers-s3
- python312Packages.private-gpt

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.knx
- python311Packages.striprtf
- python311Packages.xknxproject
- python312Packages.striprtf
- python312Packages.xknxproject

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- private-gpt
- python311Packages.llama-index
- python311Packages.private-gpt
- python312Packages.llama-index
- python312Packages.private-gpt

  :x: 4 packages failed to build:

- python311Packages.llama-index-readers-file <https://gist.github.com/natsukium/0cafae89d42bd07a1b2739860834013d>
- python311Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-s3

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.knx
- python311Packages.striprtf
- python311Packages.xknxproject
- python312Packages.striprtf
- python312Packages.xknxproject

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- private-gpt
- python311Packages.private-gpt
- python312Packages.private-gpt

  :x: 6 packages failed to build:

- python311Packages.llama-index
- python311Packages.llama-index-readers-file <https://gist.github.com/natsukium/f9bd5d94c85794d8834ba2c35373d8f9>
- python311Packages.llama-index-readers-s3
- python312Packages.llama-index
- python312Packages.llama-index-readers-file <https://gist.github.com/natsukium/cf465a957507b218fbba745e2cd7f825>
- python312Packages.llama-index-readers-s3

  :white_check_mark: 4 packages built:

- python311Packages.striprtf
- python311Packages.xknxproject
- python312Packages.striprtf
- python312Packages.xknxproject

---
### `aarch64-darwin`

  :fast_forward: 9 packages marked as broken and skipped:

- private-gpt
- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-s3
- python311Packages.private-gpt
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-s3
- python312Packages.private-gpt

  :white_check_mark: 4 packages built:

- python311Packages.striprtf
- python311Packages.xknxproject
- python312Packages.striprtf
- python312Packages.xknxproject
