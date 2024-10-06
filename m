From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-enter not working from x86_64 nixos host to aarch64 nixos target
Date: Sun, 06 Oct 2024 22:47:52 +0000
Message-ID: <346504.c2395614312@nixpkgs.nixlore.dev>
In-Reply-To: <346504@nixpkgs.nixlore.dev>
References: <346504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346504#issuecomment-2395614312
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need a staticly compiled emulator in that case as the Nix store is replaced with the entered Nix store I think, so the emulator and its dependencies no longer exist.

https://github.com/NixOS/nixpkgs/pull/334859 should help with that.
