From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.libiio
Date: Wed, 06 Dec 2023 03:54:03 +0000
Message-ID: <271226.c1842041901@nixpkgs.nixlore.dev>
In-Reply-To: <271226@nixpkgs.nixlore.dev>
References: <271226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271226#issuecomment-1842041901
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that `perl-static` fails to build due to `multiple definition` issue. I am building `pkgsStatic.perl` and encounter the same errors. This seems to have been _partially_ fixed in version 5.39.2, but not entirely... See: https://github.com/Perl/perl5/issues/21550
