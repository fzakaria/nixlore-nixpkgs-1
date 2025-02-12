From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `--include` flags are errorneously passed to `nix-store`
Date: Wed, 12 Feb 2025 18:27:31 +0000
Message-ID: <381457.c2654528365@nixpkgs.nixlore.dev>
In-Reply-To: <381457@nixpkgs.nixlore.dev>
References: <381457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381457#issuecomment-2654528365
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The good news is that the fix seems easy, the bad news is that your use case doesn't seem that can be supported, even in nixos-rebuild

Forget it, I found the issue. Should be fixed for now, can you test @clamydo?
