From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix cross compilation
Date: Sun, 22 Jun 2025 22:29:34 +0000
Message-ID: <418646.c2994490616@nixpkgs.nixlore.dev>
In-Reply-To: <418646@nixpkgs.nixlore.dev>
References: <418646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418646#issuecomment-2994490616
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This causes the testtray binary to complain about missing assets.
> 
> This is an issue with the testtray test upstream, I've opened [libsdl-org/SDL#13252](https://github.com/libsdl-org/SDL/pull/13252) to address this.

should we `fetchpatch` it in this PR or leave it for a followup you think?
