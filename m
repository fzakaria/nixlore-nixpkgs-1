From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.accelerate: fix build when torch.distributed is disabled
Date: Sun, 05 Nov 2023 03:59:17 +0000
Message-ID: <265566.c1793628406@nixpkgs.nixlore.dev>
In-Reply-To: <265566@nixpkgs.nixlore.dev>
References: <265566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265566#issuecomment-1793628406
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265566` at 42baf8f1 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- pentestgpt
- python310Packages.langchain <https://gist.github.com/natsukium/dafe1eee011b6603f5970135a6981b89>
- python311Packages.langchain <https://gist.github.com/natsukium/a820a7acb3f85a90b750848bac5b4448>

  9 packages built successfully:

- python310Packages.accelerate
- python310Packages.k-diffusion
- python310Packages.manifest-ml
- python310Packages.minichain
- python310Packages.peft
- python311Packages.accelerate
- python311Packages.k-diffusion
- python311Packages.manifest-ml
- python311Packages.peft
