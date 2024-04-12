From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge is incompatible with wine 9.5
Date: Fri, 12 Apr 2024 12:09:15 +0000
Message-ID: <300755.c2051637531@nixpkgs.nixlore.dev>
In-Reply-To: <300755@nixpkgs.nixlore.dev>
References: <300755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300755#issuecomment-2051637531
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just created [a PR](https://github.com/NixOS/nixpkgs/pull/303485) that should workaround this issue based on [robbert-vdh/yabridge#320 (comment)](https://github.com/robbert-vdh/yabridge/issues/320#issuecomment-2018993210) 😊
> 
👍
I tried this as well, but most of my plugins were broken with wine 9.5 which will probably get fixed by yabridge upstream soon but I thought I should mention it.
> > shouldn't the wine version be pinned for the yabridge package?
> 
> I think it would be best to keep it following the default staging release. What you're doing right now to pin wine uses an import for derivation, which isn't allowed in nixpkgs: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/README.md#import-from-derivation.

Oh, I didn't know about the implications importing older packages. Good to know. 👍 
> It would be possible to maintain a separate derivation of wine just for yabridge, but I think it would be too costly for what it'd add - especially since we can't guarantee a version of wine that'll work with all VSTs.

Yeah that would be too much unnecessary work.
