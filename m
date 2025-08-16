From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/direnv: `loadInNixShell` prevents loading direnv in wrapped packages' subshells (Ranger)
Date: Sat, 16 Aug 2025 13:34:41 +0000
Message-ID: <406683.c3193673541@nixpkgs.nixlore.dev>
In-Reply-To: <406683@nixpkgs.nixlore.dev>
References: <406683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406683#issuecomment-3193673541
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if there's a change to nix shell to allow it's detection i'll fix this, this issue is kinda pointless as it's not a ranger specific issue but a nix developer not wanting a `nix shell` env var issue so i'm going to close it
