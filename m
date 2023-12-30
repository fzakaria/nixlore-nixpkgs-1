From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: don't use asf abbreviation for more clarity
Date: Sat, 30 Dec 2023 14:03:35 +0000
Message-ID: <272147.c1872533804@nixpkgs.nixlore.dev>
In-Reply-To: <272147@nixpkgs.nixlore.dev>
References: <272147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272147#issuecomment-1872533804
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced the eval error locally with `nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f . -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta --show-trace >/dev/null`. It does not occur on the parent commit.
