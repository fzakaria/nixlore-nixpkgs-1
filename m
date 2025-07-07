From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush: 0.2.19 -> 0.2.20
Date: Mon, 07 Jul 2025 03:28:36 +0000
Message-ID: <422588.c3043371311@nixpkgs.nixlore.dev>
In-Reply-To: <422588@nixpkgs.nixlore.dev>
References: <422588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422588#issuecomment-3043371311
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/302092295

```console
> hydra-check brush
Build Status for nixpkgs.brush.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.brush.x86_64-linux
✔  brush-0.2.20  2025-07-07  https://hydra.nixos.org/build/302092295

> nix run 'github:NixOS/nixpkgs/1fd8bada0b6117e6c7eb54aad5813023eed37ccb#brush' -- --version
brush 0.2.20 (cargo:0.2.20)
```

It seems fixed
