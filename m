From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: add man pages
Date: Sat, 02 Dec 2023 03:02:44 +0000
Message-ID: <270939.c1837017481@nixpkgs.nixlore.dev>
In-Reply-To: <270939@nixpkgs.nixlore.dev>
References: <270939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270939#issuecomment-1837017481
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So sorry my mistake, I merged this without testing on darwin. This broke `fetchpatch`

```
/nix/store/vxsjhr9g69dc6lfh0fmbslgqnv670qmg-stdenv-darwin/setup: line 143: /nix/store/2vg7a0sppq1priabpqzi37cmcyfp9vbh-patchutils-0.3.3-man/bin/lsdiff: No such file or directory
```
