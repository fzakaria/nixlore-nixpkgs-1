From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: fix darwin and LLVM 19 build
Date: Fri, 31 Jan 2025 16:15:16 +0000
Message-ID: <374591.c2627719454@nixpkgs.nixlore.dev>
In-Reply-To: <374591@nixpkgs.nixlore.dev>
References: <374591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374591#issuecomment-2627719454
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vep` fails because the dependency `perl5.40.0-BioExtAlign-1.5.1` fails because of `dpalign.c:43:11: error: passing argument 1 of 'fputs' from incompatible pointer type [-Wincompatible-pointer-types]`
So, this should be fine
