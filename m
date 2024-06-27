From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: fix broken source downloads
Date: Thu, 27 Jun 2024 15:57:39 +0000
Message-ID: <277158.c2195089989@nixpkgs.nixlore.dev>
In-Reply-To: <277158@nixpkgs.nixlore.dev>
References: <277158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277158#issuecomment-2195089989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why is this PR needed nowadays in 2024?
> 
> Because `ofborg` currently still wants to use `22.05`. See [NixOS/ofborg@`released`/flake.nix#L4](https://github.com/NixOS/ofborg/blob/released/flake.nix?rgh-link-date=2024-06-27T15%3A52%3A20Z#L4) and [NixOS/ofborg#670](https://github.com/NixOS/ofborg/issues/670).

That's not Nixpkgs' problem - they should update to a stable Nixpkgs release.
