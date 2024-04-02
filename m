From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: a huge refactor
Date: Tue, 02 Apr 2024 14:48:09 +0000
Message-ID: <299600.c2032253748@nixpkgs.nixlore.dev>
In-Reply-To: <299600@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600#issuecomment-2032253748
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately doesn't seem to solve it for me :/
Built with `nix build --impure --verbose --expr 'with builtins.getFlake "github:atorres1985-contrib/nixpkgs/vlc"; (legacyPackages.x86_64-linux.vlc.override { enableVdpau = false; })'`
