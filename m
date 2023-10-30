From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] imagemagick: 7.1.1-19 -> 7.1.1-21
Date: Mon, 30 Oct 2023 07:38:16 +0000
Message-ID: <263344.c1784634410@nixpkgs.nixlore.dev>
In-Reply-To: <263344@nixpkgs.nixlore.dev>
References: <263344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263344#issuecomment-1784634410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I should've commented on the master PR first, as obviously the error started there
https://hydra.nixos.org/build/239405715
but my point was that perhaps backports for things that were problematic in the past might better not be merged too fast, e.g. before they get into `nixos-unstable`.
