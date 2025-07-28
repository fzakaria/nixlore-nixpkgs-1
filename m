From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mounting /run/etc-metadata fails with overlay based `/etc`
Date: Mon, 28 Jul 2025 15:36:18 +0000
Message-ID: <340511.c3127807323@nixpkgs.nixlore.dev>
In-Reply-To: <340511@nixpkgs.nixlore.dev>
References: <340511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340511#issuecomment-3127807323
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is fixed with current master. Probably due to newer `util-linux` not even using a loop device anymore for `erofs`.
Anyway this can be closed.
