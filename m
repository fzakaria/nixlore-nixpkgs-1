From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: arm-embedded
Date: Thu, 15 May 2025 19:02:37 +0000
Message-ID: <407402.c2884801653@nixpkgs.nixlore.dev>
In-Reply-To: <407402@nixpkgs.nixlore.dev>
References: <407402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407402#issuecomment-2884801653
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.gcc-arm-embedded` are binaries provided by ARM and nixpkgs is package maintained by me

`pkgs.pkgsCross.arm-embedded` are cross-compiled binaries built by nixpkgs from GCC sources (and therefore maintained by the GCC team) - they are missing multilib (https://github.com/NixOS/nixpkgs/pull/111321) and maybe couple of other features that are present in binaries provided by ARM
