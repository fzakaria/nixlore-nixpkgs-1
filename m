From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync build varies according to kernel cmdline ipv6.disable
Date: Sat, 30 Nov 2024 12:04:36 +0000
Message-ID: <360152.c2508938973@nixpkgs.nixlore.dev>
In-Reply-To: <360152@nixpkgs.nixlore.dev>
References: <360152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360152#issuecomment-2508938973
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that re-enabling ipv6 on the original machine has now caused it to match the cache.nixos.org build.
