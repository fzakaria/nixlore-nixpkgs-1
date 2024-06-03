From: "esdrastarsis" <esdrastarsis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Mon, 03 Jun 2024 17:51:00 +0000
Message-ID: <306791.c2145794555@nixpkgs.nixlore.dev>
In-Reply-To: <306791@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#issuecomment-2145794555
X-GitHub-Login: esdrastarsis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz 
> getting segmentation faults and out of memory errors on start

Try with kernel 6.10-rc1 (or rc2), I was hitting the same issue on 6.9.2.
6.10-rc1 has an important [patch](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?h=v6.10-rc2&id=959314c438caf1b62d787f02d54a193efda38880) for drm modifiers.
