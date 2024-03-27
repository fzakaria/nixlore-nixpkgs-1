From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.perl` (Perl interpreter statically linked to Musl libc)
Date: Wed, 27 Mar 2024 18:29:18 +0000
Message-ID: <295608.c2023587566@nixpkgs.nixlore.dev>
In-Reply-To: <295608@nixpkgs.nixlore.dev>
References: <295608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295608#issuecomment-2023587566
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp thanks for offering to help.

I've applied [the patch regardless](https://github.com/NixOS/nixpkgs/compare/master...bltavares:nixpkgs-upstream:pkgsStatic.perl) of it being a `stdenv.hostPlatform.isStatic` as upstream has changed for all stdlibs, but it can be checked if it would be better.
