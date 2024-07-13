From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docs (aarch64-darwin, sandbox issue)
Date: Sat, 13 Jul 2024 12:51:21 +0000
Message-ID: <326380.c2226889722@nixpkgs.nixlore.dev>
In-Reply-To: <326380@nixpkgs.nixlore.dev>
References: <326380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326380#issuecomment-2226889722
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo thanks for the link! reckenrode had notified me about @emilazy's sandbox-relevant PR in matrix, but I had trouble finding it (I was searching nixos/nixpkgs instead of nixos/nix, which I should have known since I've spent a fair amount of time on the `pattern serialization length` sandbox error error in nixos/nix).

@emilazy thanks for your input -- any chance it's related to the `/tmp` vs `/private/tmp` discrepancy on macOS? I was recently working on https://github.com/NixOS/nixpkgs/issues/262131 and noted that `--remap-path-prefix "$PWD" .` failed whereas `--remap-path-prefix /private/"$PWD" .` worked.
