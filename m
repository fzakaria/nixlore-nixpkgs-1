From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specialisation: limit the allowed characters in specialisation names
Date: Tue, 13 Aug 2024 06:33:07 +0000
Message-ID: <333952.c2285440690@nixpkgs.nixlore.dev>
In-Reply-To: <333952@nixpkgs.nixlore.dev>
References: <333952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333952#issuecomment-2285440690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` channel is blocked because of this.  It can't even evaluate, e.g. `nix eval -f. nixosTests.switchTest.outPath`

EDIT: should get fixed by https://github.com/NixOS/nixpkgs/pull/334379
