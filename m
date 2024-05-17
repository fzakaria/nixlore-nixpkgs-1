From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix build on FreeBSD native + cross
Date: Fri, 17 May 2024 19:37:31 +0000
Message-ID: <311761.c2118258607@nixpkgs.nixlore.dev>
In-Reply-To: <311761@nixpkgs.nixlore.dev>
References: <311761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311761#issuecomment-2118258607
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to remove one of the configure flags because of #311767 and its libc fix. The remaining hunk has already been litigated, so I think this one is ready to roll.
