From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cancelling a rebuild with --target-host and --build-host
Date: Thu, 01 May 2025 14:47:33 +0000
Message-ID: <403269.c2844985485@nixpkgs.nixlore.dev>
In-Reply-To: <403269@nixpkgs.nixlore.dev>
References: <403269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403269#issuecomment-2844985485
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Neither worked. The first suggestion doesn't propagate the interrupt and the second one fails with `FileNotFoundError: [Errno 2] No such file or directory: 'exec'`. Sorry, but I think not being able to cancel the build is fundamentally broken behaviour.

I think allocating a pseudo-TTY and having all its issues is also fundamentally broken behaviour.

Not saying that we shouldn't fix the issue, but allocating a pseudo-TTY (by default at least) is not the answer, that is my point.
