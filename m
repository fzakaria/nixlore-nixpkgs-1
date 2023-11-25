From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix samba-tool
Date: Sat, 25 Nov 2023 19:39:19 +0000
Message-ID: <269643.c1826406097@nixpkgs.nixlore.dev>
In-Reply-To: <269643@nixpkgs.nixlore.dev>
References: <269643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269643#issuecomment-1826406097
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I still can't find the samba-tool utility in the bin folder:

It is only present when enableDomainController is true, try the `samba4Full` derivation instead.

Note, ceph has a known race condition when building, you may need to set `--cores` to a lower count.
