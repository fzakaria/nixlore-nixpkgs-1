From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Wed, 28 Jan 2026 22:23:49 +0000
Message-ID: <375551.c3814240172@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#issuecomment-3814240172
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have worked on some image builder setups. The install works a little different though.
But my point is: I got the IPv6 setup working via cloud-init

Maybe this helps, @Atemu 

https://github.com/tcurdt/dd-install/blob/0757084d65f168c99afa8967cc9ff32f5ba2925a/dd-nixos/flake.nix#L49
