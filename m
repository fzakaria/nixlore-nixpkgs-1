From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.11] rspamd: 3.10.2 -> 3.11.1
Date: Wed, 23 Apr 2025 19:38:05 +0000
Message-ID: <395187.c2825337614@nixpkgs.nixlore.dev>
In-Reply-To: <395187@nixpkgs.nixlore.dev>
References: <395187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395187#issuecomment-2825337614
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the CPU you are using support the sse4_2 flag?

No, my CPU doesn't have this flag.

I'm surprised because IIUC, Rspamd on Debian also uses vectorscan with a strong requirement on `sse2.4`  CPU extension.
Does this mean my CPU (released in 2011) is no longer able to run an upstream rspamd?
