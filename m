From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Mon, 01 Jul 2024 17:11:28 +0000
Message-ID: <317786.c2200652563@nixpkgs.nixlore.dev>
In-Reply-To: <317786@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#issuecomment-2200652563
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Would you mind changing the meta.platforms as well?

This PR is for building tmp2-tss for Linux on macOS, e.g.
```
(import <nixpkgs> {
  localSystem = "aarch64-darwin";
  crossSystem = "x86_64-linux";
}).tpm2-tss
```
I’m not really sure if it builds _for_ macOS as-is after this change, I’ll try building tpm2-tss once my macOS builder finishes building another PR.
