From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.2.6 -> 4.4.2
Date: Sat, 28 Sep 2024 08:14:52 +0000
Message-ID: <344914.c2380562230@nixpkgs.nixlore.dev>
In-Reply-To: <344914@nixpkgs.nixlore.dev>
References: <344914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344914#issuecomment-2380562230
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same hang (for 8+ hours) for `nix-build -A python3Packages.pyshark` on the base commit (ed96506b5dcbb8d34ffe8ae0499d194ccfe9c71d) if I try to rebuild. However, on Hydra the build seems stable: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.pyshark.x86_64-linux
