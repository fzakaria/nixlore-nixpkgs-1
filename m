From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: Deprecate shortenPerlShebang
Date: Mon, 21 Jul 2025 11:51:36 +0000
Message-ID: <423640.c3096422293@nixpkgs.nixlore.dev>
In-Reply-To: <423640@nixpkgs.nixlore.dev>
References: <423640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423640#issuecomment-3096422293
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this seems like a reasonable change. 

However, as you point out in the commits, it does break some tests that expect line numbers to remain constant. So I'd like to understand this problem a bit better, and see if there are any other potential issues with this.

Other than that, it should probably go into staging (or maybe even perl-updates - once it has been updated for perl 5.42, so we can include this in the perl hydra jobset). We should get working on a perl 5.42 update quite soon, so might try to include this change in that effort.

Cc: @marcusramberg
