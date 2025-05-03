From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Sat, 03 May 2025 08:13:04 +0000
Message-ID: <405256.c2863185419@nixpkgs.nixlore.dev>
In-Reply-To: <405256@nixpkgs.nixlore.dev>
References: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256#issuecomment-2863185419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this only the check that is broken or does it break the nix sandboxing code in general?

This commit disables the check:
https://github.com/Mic92/nix-1/commit/eac59a08224ff3059586c69fb4448f9c70c57c58

`nix run github:Mic92/nix-1/eac59a08224ff3059586c69fb4448f9c70c57c58`
