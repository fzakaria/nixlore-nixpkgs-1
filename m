From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Thu, 20 Jun 2024 06:18:56 +0000
Message-ID: <311795.c2179904434@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2179904434
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an update which switches to a single NAR of dynamic executables, and also uses recursive nix in order to drastically simplify the process of determining the runtime closure of the bootstrap files while also just using nix-store to dump the NAR as previously mentioned. It needs to merge with staging before it can actually build the native stdenv on the FreeBSD side, but it does still work!
