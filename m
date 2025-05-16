From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: Apply patch to fix targeting MIPS
Date: Fri, 16 May 2025 21:21:14 +0000
Message-ID: <407132.c2887697551@nixpkgs.nixlore.dev>
In-Reply-To: <407132@nixpkgs.nixlore.dev>
References: <407132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407132#issuecomment-2887697551
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that there's no maintainers for the `newlib` package, plus your "seems to work fine", I'll go ahead and merge this.

Since this only fixes something, let's also backport this to the upcoming 25.05 channel.
