From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 17:23:17 +0000
Message-ID: <330917.c2265835132@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265835132
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the Zen maintainer

After I left it, it was re-adopted by @thiagokokada and later @JerrySM64

> to have a kernel with speculative features

(1) That feature almost joined 6.11 merge window, Linus put it aside at the last minute. (2) that feature only gets enabled if you run any of the BPF schedulers daemons, you still get EEVDF otherwise.
