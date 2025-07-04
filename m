From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: disable aarch64-linux failing test
Date: Fri, 04 Jul 2025 16:02:04 +0000
Message-ID: <422352.c3036772741@nixpkgs.nixlore.dev>
In-Reply-To: <422352@nixpkgs.nixlore.dev>
References: <422352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422352#issuecomment-3036772741
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not hide behind `lib.optionalString stdenv.hostPlatform.isAarch64`? The test doesn't fail on amd64

And... this time that test fails on x86_64-linux:
https://hydra.nixos.org/build/301760014/nixlog/1/tail
