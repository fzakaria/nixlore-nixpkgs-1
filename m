From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.spacy, python3Packages.wandb
Date: Wed, 21 Aug 2024 18:19:20 +0000
Message-ID: <329949.c2302694632@nixpkgs.nixlore.dev>
In-Reply-To: <329949@nixpkgs.nixlore.dev>
References: <329949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329949#issuecomment-2302694632
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The title is misleading - both spacy and wandb are still broken due to dependency on pathtools which doesn't support python-3.12.
