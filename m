From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_6: 6.4.0 -> 6.5.0
Date: Fri, 26 Apr 2024 07:12:18 +0000
Message-ID: <283480.c2078770929@nixpkgs.nixlore.dev>
In-Reply-To: <283480@nixpkgs.nixlore.dev>
References: <283480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283480#issuecomment-2078770929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, [review tools](https://malob.github.io/nix-review-tools-reports/) say that many builds regressed (transitively) due to this merge with log like
https://hydra.nixos.org/build/257642087/nixlog/5/tail
