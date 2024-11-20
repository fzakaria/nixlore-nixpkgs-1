From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {libllvm,isl,libiberty,libmpc}: fix references to /usr/bin/uname on native FreeBSD
Date: Wed, 20 Nov 2024 08:04:44 +0000
Message-ID: <356763.c2487822949@nixpkgs.nixlore.dev>
In-Reply-To: <356763@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763#issuecomment-2487822949
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be really excellent! I was told explicitly to not do that when I submitted my first draft of the FreeBSD stdenv rewrite :)

Interesting, what was the reasoning given? FTR, #237968 added it for Linux. I think the inclusion in the Linux stdenv also actively reduces the amount of packages that explicitly request it.

 I also don't necessarily like running the hook by default, but given that we do it for Linux already…
