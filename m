From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sat, 17 Aug 2024 08:59:44 +0000
Message-ID: <334715.rc1720743822@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.5ae444326911@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.5ae444326911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720743822
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix

Please remove `numpy` from `dependencies` and add it to `optional-dependencies.numpy`.
https://github.com/langchain-ai/langchain/blob/2907ab2297a98ea128a99046bbddf3af2c568b53/libs/community/pyproject.toml#L42-L44
