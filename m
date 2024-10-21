From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbench-pro: unpin fmt
Date: Mon, 21 Oct 2024 18:04:20 +0000
Message-ID: <350056.c2427384070@nixpkgs.nixlore.dev>
In-Reply-To: <350056@nixpkgs.nixlore.dev>
References: <350056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350056#issuecomment-2427384070
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, https://github.com/contour-terminal/termbench-pro/commit/c3926519f5b67a590948ce0c10820afef6e36ca2 dropped fmt in favour of std::format. Probably the package should be updated and fmt removed from the dependencies.
