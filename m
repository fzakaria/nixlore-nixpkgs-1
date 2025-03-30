From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.testers.runNixOSTest failure (OSError: AF_UNIX path too long) when test name is "long" on macOS
Date: Sun, 30 Mar 2025 08:58:14 +0000
Message-ID: <345911.c2764458965@nixpkgs.nixlore.dev>
In-Reply-To: <345911@nixpkgs.nixlore.dev>
References: <345911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345911#issuecomment-2764458965
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started hitting this bug myself today too. Setting `TMPDIR=/tmp` didn't really help, or maybe I'm just not setting it right? 

`TMPDIR=/tmp nix build .#checks.aarch64-darwin.luks  `
