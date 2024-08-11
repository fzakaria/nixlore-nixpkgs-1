From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Sun, 11 Aug 2024 22:45:37 +0000
Message-ID: <317496.c2282913459@nixpkgs.nixlore.dev>
In-Reply-To: <317496@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#issuecomment-2282913459
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds On my build box; `nix-build -A nixosTests.kafka` performs of a build of the `6.6.45` kernel; however - the tests after that pass.
