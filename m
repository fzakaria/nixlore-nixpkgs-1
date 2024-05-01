From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian fails to start with `The SUID sandbox helper binary was found, but is not configured correctly`
Date: Wed, 01 May 2024 03:12:05 +0000
Message-ID: <308128.c2087912597@nixpkgs.nixlore.dev>
In-Reply-To: <308128@nixpkgs.nixlore.dev>
References: <308128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308128#issuecomment-2087912597
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> same as #121694?

@eclairevoyant It could be. I just got an error related to the same problem, when using `ping`: `Lacking privilege for icmp socket`, which was fixed by setting the same bit on the binary. It seems like the same root, but I can't say for sure.
BTW: `/usr/bin/ping` can ping without the bit set.
