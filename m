From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.scipy: 1.14.1 -> 1.15.1
Date: Tue, 04 Feb 2025 13:05:04 +0000
Message-ID: <370923.c2633848382@nixpkgs.nixlore.dev>
In-Reply-To: <370923@nixpkgs.nixlore.dev>
References: <370923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370923#issuecomment-2633848382
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it now fails on aarch64-darwin, blocking roughly 1.5k jobs:
https://hydra.nixos.org/build/286997235/nixlog/5/tail

Contained in PR https://github.com/NixOS/nixpkgs/pull/377253
