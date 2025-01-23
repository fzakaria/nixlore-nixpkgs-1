From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Thu, 23 Jan 2025 04:48:48 +0000
Message-ID: <375910.c2608849531@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2608849531
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you can also tell me the revision of the nixpkgs you are currently using?

Nixpkgs Master that I use for the ollama module: `2fc5aeb049f44ed4f9e877cda8a1c334612e1d7a`
Unstable that I use for the ollama package: `9e4d5190a9482a1fb9d18adf0bdb83c6e506eaab`
Stable that I cureently use for the whole system (just in case): `107d5ef05c0b1119749e381451389eded30fb0d5`

Also just in case [my ollama configuration](https://git.voronind.com/voronind/nix/src/branch/main/config/Ollama.nix).
