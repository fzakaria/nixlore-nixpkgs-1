From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pillow: 10.0.1 -> 10.1.0
Date: Fri, 03 Nov 2023 07:47:30 +0000
Message-ID: <261282.c1791999888@nixpkgs.nixlore.dev>
In-Reply-To: <261282@nixpkgs.nixlore.dev>
References: <261282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261282#issuecomment-1791999888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.imageio` got broken by this (consequently about a hundred builds on Hydra), and upstream apparently doesn't have a working fix yet (syntax errors in tests get thrown): https://github.com/imageio/imageio/pull/1045

/cc maintainer: @Luflosi
