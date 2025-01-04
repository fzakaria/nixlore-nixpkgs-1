From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 23:10:55 +0000
Message-ID: <370949.c2571435579@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#issuecomment-2571435579
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, the patches *do not work*.

I also don't see why this should discourage you from doing compiler upgrades; this is just the fallout of it and that's up to individual package maintainers to handle themselves which, in this case, is me.

Unless you have another solution that isn't just a giant PITA, I plan to merge this as is. I'll add FIXMEs though.
