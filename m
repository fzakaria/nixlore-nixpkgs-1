From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot2 can't run with various memory allocators that aren't libc
Date: Wed, 22 May 2024 17:07:11 +0000
Message-ID: <313721.c2125347328@nixpkgs.nixlore.dev>
In-Reply-To: <313721@nixpkgs.nixlore.dev>
References: <313721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313721#issuecomment-2125347328
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, you can try `boot.kernel.sysctl."vm.max_map_count" = 2147483642;` with hardened-malloc and -light
