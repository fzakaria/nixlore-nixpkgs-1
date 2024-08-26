From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: set gcc.arch = "armv6kz", gcc.fpu = "vfpv2" for raspberryPi
Date: Mon, 26 Aug 2024 16:37:06 +0000
Message-ID: <327778.c2310617190@nixpkgs.nixlore.dev>
In-Reply-To: <327778@nixpkgs.nixlore.dev>
References: <327778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327778#issuecomment-2310617190
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Hm, found https://github.com/NixOS/nixpkgs/pull/205176#issuecomment-1343351022. Probably still worth updating the named platform preset to avoid confusion.

Also cc @samueldr. We still have product-named platforms and I think it makes sense to have reasonable defaults, even if we intend to remove them in the future.
