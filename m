From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped: 1.10.1 -> 1.11
Date: Tue, 10 Jun 2025 20:19:03 +0000
Message-ID: <415154.c2960483374@nixpkgs.nixlore.dev>
In-Reply-To: <415154@nixpkgs.nixlore.dev>
References: <415154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415154#issuecomment-2960483374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, `nixosTests.sway` fails only on aarch64, blocking `nixos-unstable`, 5/5 attempts failed:
https://hydra.nixos.org/build/299929144#tabs-buildsteps
