From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Fri, 07 Feb 2025 22:21:19 +0000
Message-ID: <373863.c2644234834@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#issuecomment-2644234834
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace -fze openat bigpemu 2>&1 | grep --line-buffered '\.so'  | nc termbin.com 9999`
Yields https://termbin.com/uucu for me, if you want to do the same we should be able to see where we diverge.

(I forgot the `-f` flag in the first command I gave you)
