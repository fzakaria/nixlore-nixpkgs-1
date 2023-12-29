From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.perl536Packages.POSIXstrftimeCompiler: mark broken for Musl
Date: Fri, 29 Dec 2023 07:09:25 +0000
Message-ID: <277297.r1798698195@nixpkgs.nixlore.dev>
In-Reply-To: <277297@nixpkgs.nixlore.dev>
References: <277297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277297#pullrequestreview-1798698195
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yep, this is correct - many POSIX{,-like} APIs in both core Perl and from CPAN modules would be broken in musl.

Reviewed-by: zakame <zakame@users.noreply.github.com>
