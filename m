From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Tue, 29 Apr 2025 08:14:47 +0000
Message-ID: <391562.c2837893053@nixpkgs.nixlore.dev>
In-Reply-To: <391562@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#issuecomment-2837893053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the update broke build on *-darwin:
https://hydra.nixos.org/build/295854561
https://hydra.nixos.org/build/295841122

/cc staging-next PR https://github.com/NixOS/nixpkgs/pull/401526
