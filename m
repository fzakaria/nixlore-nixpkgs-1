From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:39:36 +0000
Message-ID: <400194.c2945200278@nixpkgs.nixlore.dev>
In-Reply-To: <400194@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#issuecomment-2945200278
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git range-diff` can be used to compare the changes in a useful way, since GitHub does not provide UI for that:

```bash
# git fetch origin master
# git fetch origin 596cb4db3f6531f637d116c7a5f8566a91ae6cd3
# git fetch origin pull/400194/head
# git range-diff --creation-factor=100 origin/master 596cb4db3f6531f637d116c7a5f8566a91ae6cd3 FETCH_HEAD

```

At least until 596cb4db3f6531f637d116c7a5f8566a91ae6cd3 (the `rev` before I pushed my changes) gets garbage collected by GitHub, that is.
