From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-10-26
Date: Sun, 19 Nov 2023 19:32:01 +0000
Message-ID: <263535.c1817955038@nixpkgs.nixlore.dev>
In-Reply-To: <263535@nixpkgs.nixlore.dev>
References: <263535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263535#issuecomment-1817955038
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's notable that `zpool-auto-expand-partitions` broke due to rustc update? [hydra.nixos.org/build/241313798](https://hydra.nixos.org/build/241313798)

It was only tangentially related to the rustc update; the true culprit was actually the LLVM update (according to some searching). Fix is here: https://github.com/NixOS/nixpkgs/pull/268562.
