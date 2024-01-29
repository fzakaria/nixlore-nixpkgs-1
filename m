From: "gaurang-ingale" <gaurang-ingale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix: microsoft-edge: msedge-sandbox hardened kernel
Date: Mon, 29 Jan 2024 23:48:32 +0000
Message-ID: <284843.c1915776451@nixpkgs.nixlore.dev>
In-Reply-To: <284843@nixpkgs.nixlore.dev>
References: <284843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284843#issuecomment-1915776451
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> suid wrappers get set with the security.wrappers option. I haven’t used it much so not sure how to use it with edge looking for a specific path.
>
> not immediately seeing chromium doing this. But how security.wrappers works is where I would start

Yeah, was thinking the same. I will study `security.wrappers` in the coming days to see how one could use it inside derivations directly.
