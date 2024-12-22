From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: fix FileHashes
Date: Sun, 22 Dec 2024 06:30:14 +0000
Message-ID: <367241.c2558348930@nixpkgs.nixlore.dev>
In-Reply-To: <367241@nixpkgs.nixlore.dev>
References: <367241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367241#issuecomment-2558348930
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run the NixOS test with `nix-build -A nixosTests.binary-cache`. However, I recently discovered that this test has regressed some time ago and nobody seems to have noticed. I've been trying to figure out why.

You could also test manually by doing something like the example in the [manual](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-binary-cache).
