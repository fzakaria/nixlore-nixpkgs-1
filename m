From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Sat, 08 Jun 2024 21:15:09 +0000
Message-ID: <317138.c2156186589@nixpkgs.nixlore.dev>
In-Reply-To: <317138@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#issuecomment-2156186589
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which exact command are you running? `nix-build -A nixosTests.ydotool` passes for me.

Update: It passed after rebasing onto latest master, but not when building the original version! Try building the latest version of the branch.
