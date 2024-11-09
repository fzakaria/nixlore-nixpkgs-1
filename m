From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Sat, 09 Nov 2024 16:33:31 +0000
Message-ID: <299680.c2466277240@nixpkgs.nixlore.dev>
In-Reply-To: <299680@nixpkgs.nixlore.dev>
References: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680#issuecomment-2466277240
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the closure sizes are bloated on x86_64-darwin but not on aarch64-darwin.

https://hydra.nixos.org/build/275641501#tabs-details ncdu.x86_64-darwin / 1021.70 MiB / 2024-10-21
https://hydra.nixos.org/build/275642591#tabs-details ncdu.aarch64-darwin / 13.02 MiB / 2024-10-21
https://hydra.nixos.org/build/274996138#tabs-details zf.x86_64-darwin / 1020.67 MiB / 2024-10-13
https://hydra.nixos.org/build/274952690#tabs-details zf.aarch64-darwin / 0.46 MiB / 2024-10-14
