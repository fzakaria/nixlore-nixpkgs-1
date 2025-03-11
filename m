From: "tohmais" <tohmais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: unleashed-recompiled
Date: Tue, 11 Mar 2025 03:29:32 +0000
Message-ID: <386262.c2712480182@nixpkgs.nixlore.dev>
In-Reply-To: <386262@nixpkgs.nixlore.dev>
References: <386262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386262#issuecomment-2712480182
X-GitHub-Login: tohmais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the Flatpak worked, at least for me, without steam-run. However, there's probably a good chance it only works because I have the dependencies it needs loaded as part of my `programs.nix-ld.libraries` set already. Dunno though, because it just worked out of the box and I didn't need to debug anything.
