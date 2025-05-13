From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/direnv: `loadInNixShell` prevents loading direnv in wrapped packages' subshells (Ranger)
Date: Tue, 13 May 2025 11:08:17 +0000
Message-ID: <406683.c2876054112@nixpkgs.nixlore.dev>
In-Reply-To: <406683@nixpkgs.nixlore.dev>
References: <406683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406683#issuecomment-2876054112
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no specific env var set for `nix shell` so it takes a guess
