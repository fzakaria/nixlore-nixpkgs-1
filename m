From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haven-cli: 3.0.7 -> 3.3.4
Date: Tue, 21 May 2024 19:26:34 +0000
Message-ID: <313229.r2069465251@nixpkgs.nixlore.dev>
In-Reply-To: <313229@nixpkgs.nixlore.dev>
References: <313229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313229#pullrequestreview-2069465251
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 313229` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- haven-cli
- haven-cli.source

fixes https://hydra.nixos.org/build/259532567 and https://hydra.nixos.org/build/259494720, marks https://hydra.nixos.org/build/259349475 bad, aarch64-darwin works on hydra (https://hydra.nixos.org/build/259367599) and builds according to author, but ofborg has yet to confirm it at time of writing. Waiting for ofborg

zhf https://github.com/NixOS/nixpkgs/issues/309482

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
