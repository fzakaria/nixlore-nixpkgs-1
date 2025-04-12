From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Sat, 12 Apr 2025 14:22:16 +0000
Message-ID: <398156.c2798850438@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2798850438
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be okay as a stop‐gap to get Emacs unblocked for now but it’s really a hack. AFAIK Homebrew don’t need to do this kind of thing to get GCC working; we should really figure out why we have to, as it’s likely an issue with our toolchain. We’ve tried to remove hooks that work around bugs in our Darwin toolchain recently, I’d hate to regress on that front.
