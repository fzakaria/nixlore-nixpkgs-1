From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite segfault on startup
Date: Fri, 04 Oct 2024 10:44:46 +0000
Message-ID: <346368.c2393408483@nixpkgs.nixlore.dev>
In-Reply-To: <346368@nixpkgs.nixlore.dev>
References: <346368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346368#issuecomment-2393408483
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `quartus-prime-lite` (the binary) is an artifact of the packaging process that shouldn't actually be there?

Try running `quartus` instead.
 
(I'm on NixOS 24.05 with GNOME and `NIXPKGS_ALLOW_UNFREE=1 nix-build -A quartus-prime-lite && ./result/bin/quartus` opens the GUI just fine for me on both nixos-24.05 and nixpkgs-unstable branches.)
