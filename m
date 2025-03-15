From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty | error while loading shared libraries: libappstream.so.5
Date: Sat, 15 Mar 2025 21:55:11 +0000
Message-ID: <368742.c2727017100@nixpkgs.nixlore.dev>
In-Reply-To: <368742@nixpkgs.nixlore.dev>
References: <368742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368742#issuecomment-2727017100
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still broken? In other words do any of the following commands fail?

- `nix run nixpkgs#ghostty`
- `nix run github:ghostty-org/ghostty`

(I know the ghostty github failing probably wouldn't be a nixpkgs issue but ok)
