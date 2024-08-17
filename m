From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sat, 17 Aug 2024 09:15:41 +0000
Message-ID: <334715.rc1720745757@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.208b7bb36e8e@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.208b7bb36e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720745757
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix

`numpy` should go to `optional-dependencies.numpy`.
https://github.com/langchain-ai/langchain/blob/bd261456f6b8f183f0f95fe92da941cb5b46226d/libs/langchain/pyproject.toml#L45-L47
