From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix eval ".#pkgsCross.aarch64-multiplatform"` loops
Date: Thu, 12 Sep 2024 02:51:26 +0000
Message-ID: <341274.c2345161598@nixpkgs.nixlore.dev>
In-Reply-To: <341274@nixpkgs.nixlore.dev>
References: <341274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341274#issuecomment-2345161598
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin i think it's a nix flake bug

you can use `nix eval --raw .#pkgsCross.aarch64-multiplatform`

this was fixed in newer nix https://nix.dev/manual/nix/2.23/release-notes/rl-2.22#other-changes
