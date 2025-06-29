From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickshell: fails to launch on aarch64-linux
Date: Sun, 29 Jun 2025 14:04:52 +0000
Message-ID: <420685.c3016728138@nixpkgs.nixlore.dev>
In-Reply-To: <420685@nixpkgs.nixlore.dev>
References: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685#issuecomment-3016728138
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad, wrong command. `nix build --expr '(import <nixpkgs> {}).callPackage ./default.nix {}' --impure`

This also builds a working quickshell!! 🎉
