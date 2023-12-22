From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/zerotierone: Update Zerotier's Nix module to include to ability to define local.conf in Nix
Date: Fri, 22 Dec 2023 15:08:46 +0000
Message-ID: <275095.c1867794662@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095#issuecomment-1867794662
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Some nitpicks:

Just noticed that this PR has been merged with several commits messages like:

5fff7f40788a Update zerotierone.nix per input
7b83a839dc9f Fix bash prestart script syntax error
996bbe5bd96e delete trailing whitespace at row 70
8af401d3cfc4 Update zerotierone.nix per input
b233faab8289 Update zerotierone.nix
36791bab6a50 Update zerotierone.nix
0b357293e8b1 Update zerotierone.nix
097f2b673741 Update zerotierone.nix

Don't think this fits with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
