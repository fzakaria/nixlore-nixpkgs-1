From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo,clippy,rustc,rustfmt: 1.77.2 -> 1.78.0
Date: Sat, 01 Jun 2024 06:43:20 +0000
Message-ID: <309580.c2143327104@nixpkgs.nixlore.dev>
In-Reply-To: <309580@nixpkgs.nixlore.dev>
References: <309580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309580#issuecomment-2143327104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `rustc` won't build on aarch64-darwin now:
  ```
  cargo:warning=error: unknown target CPU 'apple-a13'
  cargo:warning=note: valid target CPU values are: mvp, bleeding-edge, generic
  ```
  [on Hydra](https://hydra.nixos.org/build/261783693) and I can reproduce the same locally.
  /cc #316075
