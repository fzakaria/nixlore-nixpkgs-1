From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: 138.0.4-1 -> 139.0-1
Date: Sun, 01 Jun 2025 20:26:33 +0000
Message-ID: <412093.c2927847379@nixpkgs.nixlore.dev>
In-Reply-To: <412093@nixpkgs.nixlore.dev>
References: <412093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412093#issuecomment-2927847379
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DominicWrege How do you feel about dropping this package in favor of `librewolf`? It would avoid delaying reviews for security critical package and be more in line with nixpkgs policy were source build should be preferred.

Also as of now `librewolf-bin` does not meet the criteria for security critical & fast moving packages, we should have at least one active committer in the maintainers.
