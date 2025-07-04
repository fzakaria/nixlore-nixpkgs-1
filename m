From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] qt6: 6.9.0 -> 6.9.1
Date: Fri, 04 Jul 2025 14:17:35 +0000
Message-ID: <415929.c3036454510@nixpkgs.nixlore.dev>
In-Reply-To: <415929@nixpkgs.nixlore.dev>
References: <415929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415929#issuecomment-3036454510
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, qtwebengine apparently regressed on aarch64-darwin, though I don't expect that's considered important:
https://hydra.nixos.org/build/301703731
