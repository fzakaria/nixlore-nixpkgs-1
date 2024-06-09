From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Sun, 09 Jun 2024 06:53:07 +0000
Message-ID: <317138.c2156354359@nixpkgs.nixlore.dev>
In-Reply-To: <317138@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#issuecomment-2156354359
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On commit 8a0e50ac8b292f8eff8849aba4c2e2d1ca5f90b6, `nix-build -A nixosTests.ydotool` and `nix build .#nixosTests.ydotool.headless` both pass. I've tested the first one on two machines and the last one on one machine.
