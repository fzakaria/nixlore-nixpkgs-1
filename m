From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sat, 17 Aug 2024 09:14:18 +0000
Message-ID: <334715.rc1720745607@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.06a929946ca8@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.06a929946ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720745607
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix

Please remove `langchain` from `dependencies`.
https://github.com/langchain-ai/langchain/blob/a06818a6543793e1b21f5896135244949e02c8e1/libs/partners/openai/pyproject.toml#L24-L28
