From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: add `--strip-debug` flag to `llvm-strip`
Date: Sat, 21 Jun 2025 09:38:51 +0000
Message-ID: <417717.c2993488911@nixpkgs.nixlore.dev>
In-Reply-To: <417717@nixpkgs.nixlore.dev>
References: <417717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417717#issuecomment-2993488911
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the break, i am now testing the fix.
I'll also try to extend the nixos VM test to better detect kernel module loading fails.
