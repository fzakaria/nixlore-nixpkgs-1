From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Wed, 20 Dec 2023 15:39:14 +0000
Message-ID: <275647.c1864701290@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1864701290
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with Perl but I found out that: 

> Constants from lexical variables potentially modified elsewhere are no longer permitted
> […]
> This usage was deprecated, and as of Perl 5.32 is no longer allowed

Source: https://perldoc.perl.org/perldiag#Constants-from-lexical-variables-potentially-modified-elsewhere-are-no-longer-permitted

There are mentions of `perl-5.38` (> Perl 5.32) in my logs.
