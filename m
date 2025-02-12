From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `--include` flags are errorneously passed to `nix-store`
Date: Wed, 12 Feb 2025 17:13:28 +0000
Message-ID: <381457.c2654362979@nixpkgs.nixlore.dev>
In-Reply-To: <381457@nixpkgs.nixlore.dev>
References: <381457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381457#issuecomment-2654362979
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clamydo The good news is that the fix seems easy, the bad news is that your use case doesn't seem that can be supported, even in `nixos-rebuild`: https://github.com/NixOS/nixpkgs/blob/911b3572a0dd4978144f7b2ca54ce51e79013d83/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L305-L306.

If this worked in `nixos-rebuild`, can you post the result with running your configuration with `nixos-rebuild --verbose`?
