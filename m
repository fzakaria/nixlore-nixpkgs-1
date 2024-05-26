From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk17, openjfx17, corretto17: update
Date: Sun, 26 May 2024 21:05:26 +0000
Message-ID: <313927.c2132395475@nixpkgs.nixlore.dev>
In-Reply-To: <313927@nixpkgs.nixlore.dev>
References: <313927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313927#issuecomment-2132395475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation.  Test case e.g.:
```bash
nix eval -f. corretto17.outPath --argstr system x86_64-darwin
```

Blocking the `nixpkgs-unstable` channel via https://hydra.nixos.org/build/261305243
