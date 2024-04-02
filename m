From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Tue, 02 Apr 2024 03:43:13 +0000
Message-ID: <299623.c2031016649@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#issuecomment-2031016649
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CNR at 63d7ba59d7d6. It consistently builds to `/nix/store/41nylr1jx656aki1xhw5x44fp4c36l8s-perl-static-x86_64-unknown-linux-musl-5.38.2` on my machine. edit: both `-v` and `-V` exit correctly
