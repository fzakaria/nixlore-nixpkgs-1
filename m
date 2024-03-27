From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.perl` (Perl interpreter statically linked to Musl libc)
Date: Wed, 27 Mar 2024 13:26:06 +0000
Message-ID: <295608.c2022763314@nixpkgs.nixlore.dev>
In-Reply-To: <295608@nixpkgs.nixlore.dev>
References: <295608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295608#issuecomment-2022763314
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an [upstream issue](https://github.com/Perl/perl5/issues/21550), with a [patch](https://github.com/Perl/perl5/commit/ba6e2c38aafc23cf114f3ba0d0ff3baead34328b) reported to fix it.

The commit has been already applied to Perl 5.39.2, so I'm unsure if it's better to attempt to patch 5.38 (current version), or to attempt to upgrade nixpkgs to 5.39.9 instead.
