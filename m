From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: 3.0.2 -> 3.1.1
Date: Mon, 27 Nov 2023 17:36:00 +0000
Message-ID: <268984.c1828312189@nixpkgs.nixlore.dev>
In-Reply-To: <268984@nixpkgs.nixlore.dev>
References: <268984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268984#issuecomment-1828312189
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268984` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

huh, the ofborg eval doesn't see the change...
It builds fine localy on x86_64-linux.

@ofborg build nerdfonts

Breaking change, no backport before 23.11 release. Backport requires release notes
