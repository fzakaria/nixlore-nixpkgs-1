From: "mackereldev" <mackereldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdragon-docker: init at 12.0.4
Date: Sun, 02 Mar 2025 06:45:24 +0000
Message-ID: <386309.c2692587393@nixpkgs.nixlore.dev>
In-Reply-To: <386309@nixpkgs.nixlore.dev>
References: <386309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386309#issuecomment-2692587393
X-GitHub-Login: mackereldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you replicate this behavior in a non-nixos system?

I've never set up Nix in a non-nixos system, so it may take me some time to test it properly, but I'm happy to do so.

I forgot to mention: so far, testing of .z64 files produced by `libdragon-docker` has been done in [ares](https://github.com/ares-emulator/ares). The compiled ROMs seem to work as expected. I've also tested that `disasm` works, and since `ares` manages to run the .z64 file just fine, I'm inclined to believe that the output of `disasm` is at least passable. There may be a way to properly test its output, but I don't expect it to be incorrect given the context.
