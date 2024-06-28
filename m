From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: 2.2.0-unstable-2024-05-24 -> 2.2.0-unstable-2024-06-25
Date: Fri, 28 Jun 2024 23:10:20 +0000
Message-ID: <323220.c2197758274@nixpkgs.nixlore.dev>
In-Reply-To: <323220@nixpkgs.nixlore.dev>
References: <323220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323220#issuecomment-2197758274
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked for me:
```bash
nix build --print-out-paths \
github:romildo/nixpkgs/8503bc2d9542379a3863ab5dbac0d76ac6456304#nordi
```

```bash
/nix/store/sw780bwdj9bg2jhysc0abncr67gdipxg-nordic-2.2.0-unstable-2024-06-25
```
