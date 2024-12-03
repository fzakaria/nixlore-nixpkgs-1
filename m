From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sile, sile.dev sile.doc sile.man on darwin since 0.15.6
Date: Tue, 03 Dec 2024 11:57:25 +0000
Message-ID: <361005.c2514350586@nixpkgs.nixlore.dev>
In-Reply-To: <361005@nixpkgs.nixlore.dev>
References: <361005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361005#issuecomment-2514350586
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SILE formula on Homebrew has been blocked on some unrelated Lua issues for a few weeks, but that just got unblocked today, and I just tried to get [a bump to v0.15.6 building there](https://github.com/Homebrew/homebrew-core/pull/197800). It has linking issues related to `rusile` too, so this is almost certainly an upstream issue. Looking into it.
