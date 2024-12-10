From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Tue, 10 Dec 2024 13:16:30 +0000
Message-ID: <361461.c2531609628@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2531609628
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Um this PR currently does not build the sample I provided. My guess is that I'm referencing `config.boot.kernelPackages` which is also touched by [bcachefs module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/bcachefs.nix#L140) if it is enabled. I'm currently out of idea of how to fix it.
