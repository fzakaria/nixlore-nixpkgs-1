From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinygrad: 0.8.0 -> 0.9.0
Date: Mon, 03 Jun 2024 14:48:45 +0000
Message-ID: <316931.c2145399204@nixpkgs.nixlore.dev>
In-Reply-To: <316931@nixpkgs.nixlore.dev>
References: <316931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316931#issuecomment-2145399204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge should we patch this file with `${lib.getExe pkgs.clang}` ?
https://github.com/tinygrad/tinygrad/blob/6fcf220b2192157bf5d7ac35d80165a62f16b067/tinygrad/runtime/ops_clang.py#L10
