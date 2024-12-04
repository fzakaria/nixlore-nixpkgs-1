From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Wed, 04 Dec 2024 00:15:34 +0000
Message-ID: <361201.c2515851950@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2515851950
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, I can confirm that's the case by running `nix run .#clang_15 -- --print-supported-cpus`.

However, doing the same with `.#clang_16` shows support for `raptorlake`. My machine is `raptorlake`, and yet `Sys.CPU_NAME` is showing `alderlake`. A bit weird but I'm satisfied about why I'm hitting this AVX bug on LLVM 15.x versions :+1:
