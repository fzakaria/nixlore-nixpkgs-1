From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.langchain-community: 0.2.1 -> 0.2.4
Date: Tue, 11 Jun 2024 13:56:36 +0000
Message-ID: <318786.rc1634942762@nixpkgs.nixlore.dev>
In-Reply-To: <318786.patch.8a4e3469e6b8@nixpkgs.nixlore.dev>
References: <318786@nixpkgs.nixlore.dev> <318786.patch.8a4e3469e6b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318786#discussion_r1634942762
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix

Please remove all of `optional-dependencies`.
See the changelog, https://github.com/langchain-ai/langchain/releases/tag/langchain%3D%3D0.2.3.
