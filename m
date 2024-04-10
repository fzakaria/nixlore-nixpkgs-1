From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to start
Date: Wed, 10 Apr 2024 20:57:28 +0000
Message-ID: <303157.c2048423613@nixpkgs.nixlore.dev>
In-Reply-To: <303157@nixpkgs.nixlore.dev>
References: <303157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303157#issuecomment-2048423613
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try a nixpkgs from before the update `NIXPKGS_ALLOW_UNFREE=1 nix run "github:nixos/nixpkgs/fd281bd6b7d3e32ddfa399853946f782553163b5#discord" --impure`

also try newest canary
