From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Sun, 10 Nov 2024 17:21:34 +0000
Message-ID: <353490.c2466815820@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2466815820
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds good to me, although I can imagine edge cases where you would want a bona fide `.sh` (e.g. I was working on some `kexec` stuff where I restricted the boot script to POSIX shell for portability).

Ok, so maybe the check needs to be slightly more elaborate: "shebang must match file extension"?
