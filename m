From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-10-26
Date: Mon, 30 Oct 2023 04:59:54 +0000
Message-ID: <263535.c1784483746@nixpkgs.nixlore.dev>
In-Reply-To: <263535@nixpkgs.nixlore.dev>
References: <263535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263535#issuecomment-1784483746
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3*Packages.aiobotocore` fails tests (on all platforms), blocking ~2.8k builds
  https://hydra.nixos.org/build/239657361/nixlog/1/tail
  Maintainer: @teh
  Fixed: 372d64747ce2f1f755f8e4c3f520f558d0a069c4
