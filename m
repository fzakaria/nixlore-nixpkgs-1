From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] qt6: 6.9.0 -> 6.9.1
Date: Thu, 10 Jul 2025 11:58:08 +0000
Message-ID: <415929.c3057145846@nixpkgs.nixlore.dev>
In-Reply-To: <415929@nixpkgs.nixlore.dev>
References: <415929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415929#issuecomment-3057145846
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, qtwebengine apparently regressed on aarch64-darwin, though I don't expect that's considered important: https://hydra.nixos.org/build/301703731

Should be fixed by https://github.com/NixOS/nixpkgs/pull/423843, https://github.com/NixOS/nixpkgs/pull/424029 and https://github.com/NixOS/nixpkgs/pull/424034.
