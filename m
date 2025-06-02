From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Mon, 02 Jun 2025 14:02:57 +0000
Message-ID: <413202.c2930885477@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-2930885477
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also does it work with a kernel > 6.13.6?

I was under the impression that since https://bughunters.google.com/blog/5424842357473280/zen-and-the-art-of-microcode-hacking (which is pretty bad if the origin of the microcode cannot be proven), older microcode would not be loaded due to https://github.com/gregkh/linux/commit/c162ba4f45ab6ef3b7114af6fb419f1833f050c0
Looking at the dates in the file name it looks like a bunch of them will be rejected (at least for AMD CPUs).
