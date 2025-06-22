From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu: add g prefix for compatibility of macos homebrew
Date: Sun, 22 Jun 2025 01:08:30 +0000
Message-ID: <418166.c2993853249@nixpkgs.nixlore.dev>
In-Reply-To: <418166@nixpkgs.nixlore.dev>
References: <418166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418166#issuecomment-2993853249
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely recall that there was something that didn't behave super nicely when symlinking, but the only thing I can think of is the title of the manpages, which isn't affected by `--program-prefix` anyway. I attempted some investigation here and only managed to confuse myself further, so I'm happy withdrawing my argument and going with symlinks
