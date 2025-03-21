From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-darwin NixOS Test Driver VM with graphical interface hangs on network access
Date: Fri, 21 Mar 2025 17:38:18 +0000
Message-ID: <391833.c2744031928@nixpkgs.nixlore.dev>
In-Reply-To: <391833@nixpkgs.nixlore.dev>
References: <391833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391833#issuecomment-2744031928
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this with other NixOS tests that use networking, some of them hang more or less on macOS.
It seems like the Qemu configuration could be improved (assuming there are no bugs in the networking layer).
I don't have much experience debugging Qemu networking on macOS. Will ask around to see if someone knows how to approach this best.
