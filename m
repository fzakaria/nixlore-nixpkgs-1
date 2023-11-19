From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.8.1 -> 3.8.2
Date: Sun, 19 Nov 2023 18:37:27 +0000
Message-ID: <268491.c1817941247@nixpkgs.nixlore.dev>
In-Reply-To: <268491@nixpkgs.nixlore.dev>
References: <268491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268491#issuecomment-1817941247
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to staging-next for testing, builds `passthru.tests` with no new failures, macos 10.15 & nixos x86_64. `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants build happily, x86_64.
