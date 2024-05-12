From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim lockfile generation fails: `SIGBUS: Illegal storage access`
Date: Sun, 12 May 2024 16:26:17 +0000
Message-ID: <308593.c2106306631@nixpkgs.nixlore.dev>
In-Reply-To: <308593@nixpkgs.nixlore.dev>
References: <308593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308593#issuecomment-2106306631
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this error still happen if you remove your `~/.nimble` directory?

Happens for me on aarch64-darwin even if I remove ~/.nimble, works on linux.
