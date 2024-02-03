From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.safetensors: fix build on darwin
Date: Sat, 03 Feb 2024 07:44:37 +0000
Message-ID: <285976.c1925201351@nixpkgs.nixlore.dev>
In-Reply-To: <285976@nixpkgs.nixlore.dev>
References: <285976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285976#issuecomment-1925201351
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285976` at b2dee495 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.cleanlab
- python311Packages.farm-haystack

  6 packages failed to build:

- python311Packages.gradio <https://gist.github.com/natsukium/f7189ae9e3469fdd7e28633ff0c0ff20>
- python311Packages.k-diffusion
- python311Packages.shap <https://gist.github.com/natsukium/148084feffd58aec7bc5a3f60ad25c1d>
- python311Packages.skorch <https://gist.github.com/natsukium/4be2d0fad69af6768e7e5b0b28913af7>
- python311Packages.spacy-transformers
- rclip <https://gist.github.com/natsukium/71516af8f3d2d556005ce4b97fd44b74>

  14 packages built successfully:

- python311Packages.accelerate
- python311Packages.diffusers
- python311Packages.effdet
- python311Packages.manifest-ml
- python311Packages.open-clip-torch
- python311Packages.optimum
- python311Packages.peft
- python311Packages.safetensors
- python311Packages.sentence-transformers
- python311Packages.stanza
- python311Packages.timm
- python311Packages.torchinfo
- python311Packages.transformers
- python311Packages.txtai
