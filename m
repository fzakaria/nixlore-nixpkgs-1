From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Thu, 11 Apr 2024 15:17:39 +0000
Message-ID: <302050.c2049942267@nixpkgs.nixlore.dev>
In-Reply-To: <302050@nixpkgs.nixlore.dev>
References: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050#issuecomment-2049942267
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR for risc mentioned it was a qemu issue, but didn't have any links to upstream. Ensuring the bug is reported upstream would probably be a good thing to do.

That said the rationale for disabling the tests on risc apply to armv6l imo. Only masochists are building Nixpkgs on their raspberry pi 1s, it takes days or even weeks. The emulator is the sane way to do it. (Especially because armv6l isn't in the cache).
