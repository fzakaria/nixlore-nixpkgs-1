From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dpdk: 24.07 -> 25.03
Date: Wed, 30 Apr 2025 09:07:10 +0000
Message-ID: <402786.c2841310721@nixpkgs.nixlore.dev>
In-Reply-To: <402786@nixpkgs.nixlore.dev>
References: <402786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402786#issuecomment-2841310721
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for your feedback. In VPP I tested with `replace-fail` in both substitution commands and noticed, that the first one is no longer needed with the os-release fake. Furthermore the xdp plugins seem to compile out of the box now. So I removed the fixme comment and enabled the xdp feature by default.
