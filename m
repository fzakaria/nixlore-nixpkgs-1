From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-06-24
Date: Thu, 04 Jul 2024 07:33:34 +0000
Message-ID: <322145.c2208307669@nixpkgs.nixlore.dev>
In-Reply-To: <322145@nixpkgs.nixlore.dev>
References: <322145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322145#issuecomment-2208307669
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `wolfssl` on aarch64-darwin segfaults during unit tests (repeatedly)
  That would block the `nixpkgs-unstable` channel: https://hydra.nixos.org/build/264903993
  Maintainers: @fabaff, @vifino
  https://github.com/NixOS/nixpkgs/pull/324515
