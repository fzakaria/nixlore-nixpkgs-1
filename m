From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rubyPackages.{curses,gtk3,hpricot,iconv,libxml-ruby}: fix package build failures
Date: Tue, 30 Jul 2024 13:29:37 +0000
Message-ID: <330053.r2207698920@nixpkgs.nixlore.dev>
In-Reply-To: <330053@nixpkgs.nixlore.dev>
References: <330053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330053#pullrequestreview-2207698920
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 330053` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ejson

  16 packages built:

- rubyPackages.curses (rubyPackages_3_1.curses)
- rubyPackages.gtk3 (rubyPackages_3_1.gtk3)
- rubyPackages.hpricot (rubyPackages_3_1.hpricot)
- rubyPackages.iconv (rubyPackages_3_1.iconv)
- rubyPackages.libxml-ruby (rubyPackages_3_1.libxml-ruby)
- rubyPackages_3_2.curses
- rubyPackages_3_2.gtk3
- rubyPackages_3_2.hpricot
- rubyPackages_3_2.iconv
- rubyPackages_3_2.libxml-ruby
- rubyPackages_3_3.curses
- rubyPackages_3_3.gtk3
- rubyPackages_3_3.hpricot
- rubyPackages_3_3.iconv
- rubyPackages_3_3.libxml-ruby
- vpsfree-client

`ejson` doesn't even pass go and collect $200 on `master` because `rubyPackages.hpricot` fails to build, so that's no reason to hold this PR up.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
