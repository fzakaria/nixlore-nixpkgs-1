From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcaudiolib, espeak-ng: fix darwin builds
Date: Mon, 16 Oct 2023 07:52:22 +0000
Message-ID: <261272.c1763922671@nixpkgs.nixlore.dev>
In-Reply-To: <261272@nixpkgs.nixlore.dev>
References: <261272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261272#issuecomment-1763922671
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I'm not sure why nixpkgs-review on x86_64-darwin only built pcaudiolib (`nix-build -A espeak-ng` built both pcaudiolib and espeak-ng):

`mbrolaSupport` is enabled by default, while `mbrola` is marked as Linux-only. Did you forget something in the PR?

EDIT: opened #261351.
