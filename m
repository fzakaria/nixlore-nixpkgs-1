From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ld-audit-search-mod: init at 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 05:49:22 +0000
Message-ID: <418244.c3157489945@nixpkgs.nixlore.dev>
In-Reply-To: <418244@nixpkgs.nixlore.dev>
References: <418244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418244#issuecomment-3157489945
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reading:

- https://github.com/NixOS/nixpkgs/issues/327854

I encountered also:

- https://github.com/NixOS/nixpkgs/pull/248547
- https://github.com/NixOS/nixpkgs/pull/59595

Which made me feel like I am a complete noob on these subjects. Still though, this PR seems very simple and legitimate, and it should be compatible even if we'd decide to perform a change to binutils / glibc.

I also think it shouldn't be a problem to see the NixOS module added here too. One thing that was weird for me in upstream's README is this:

- https://github.com/DDoSolitary/ld-audit-search-mod/issues/1
