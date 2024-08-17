From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sat, 17 Aug 2024 09:06:22 +0000
Message-ID: <334715.rc1720744591@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.9813b1c29df8@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.9813b1c29df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720744591
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix

Please remove `pydantic` from `dependencies` and add it to `optional-dependencies.pydantic`.
https://github.com/langchain-ai/langchain/blob/df98552b6f1e3f81c153703b9a47c0d7e62890d6/libs/core/pyproject.toml#L33-L35
