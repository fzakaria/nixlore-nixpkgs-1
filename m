From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Faster SquashFS decompression of Nix Store
Date: Wed, 11 Sep 2024 12:40:33 +0000
Message-ID: <341149.c2343561353@nixpkgs.nixlore.dev>
In-Reply-To: <341149@nixpkgs.nixlore.dev>
References: <341149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341149#issuecomment-2343561353
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of suggesting that too, but from what I can tell, it'll use more memory doing it in parallel, and changing the kernel config would remove the option for the user to override it, so the only way we can have this configurable by users without a kernel rebuild is to leave it on single-threaded decompression by default. :(
