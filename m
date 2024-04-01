From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth-related kernel null pointer dereference
Date: Mon, 01 Apr 2024 00:48:24 +0000
Message-ID: <300547.c2028977197@nixpkgs.nixlore.dev>
In-Reply-To: <300547@nixpkgs.nixlore.dev>
References: <300547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300547#issuecomment-2028977197
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also confirm that [this patch](https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?id=1c3366abdbe884) resolves the issue with kernel 6.6.23
