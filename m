From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Sun, 29 Sep 2024 10:38:25 +0000
Message-ID: <336633.r2335821530@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#pullrequestreview-2335821530
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer `INSTALL_MOD_PATH` over copying after the fact, but this approach works as well.
Running this on my system now, LGTM
