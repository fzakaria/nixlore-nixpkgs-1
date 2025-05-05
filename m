From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: Fix compiler and output crashing on macOS Sequoia 15.4
Date: Mon, 05 May 2025 22:51:41 +0000
Message-ID: <404245.c2852557358@nixpkgs.nixlore.dev>
In-Reply-To: <404245@nixpkgs.nixlore.dev>
References: <404245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404245#issuecomment-2852557358
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU `sambamba` was "unlocked" by this change here since the compiler is now built. `cheesecutter` is a dependency of `SDL_compat` that is already broken.
