From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: put tests into passthru
Date: Sat, 15 Jun 2024 07:43:01 +0000
Message-ID: <277579.c2169185415@nixpkgs.nixlore.dev>
In-Reply-To: <277579@nixpkgs.nixlore.dev>
References: <277579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277579#issuecomment-2169185415
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to evaluate on my machine:

```
nix-eval-jobs -- --force-recurse nixos/release-small.nix  306.57s user 137.58s system 52% cpu 14:04.92 total
```
