From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable fixed derviation in bazel projects (w/ bzlmod)
Date: Sun, 29 Dec 2024 15:23:48 +0000
Message-ID: <369091.c2564757798@nixpkgs.nixlore.dev>
In-Reply-To: <369091@nixpkgs.nixlore.dev>
References: <369091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369091#issuecomment-2564757798
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Case in point: `nix-build -A bant` is broken in current nixpkgs head again...

I am also at #38c3 if someone can help figuring out how to get this resolved.
