From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.1.2 -> 9.2.0
Date: Mon, 23 Dec 2024 08:42:25 +0000
Message-ID: <366483.c2559215601@nixpkgs.nixlore.dev>
In-Reply-To: <366483@nixpkgs.nixlore.dev>
References: <366483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366483#issuecomment-2559215601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently broke the build on *-darwin and consequently is blocking the `nixpkgs-unstable` channel.  Example on Hydra:
https://hydra.nixos.org/build/282509711
