From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: doesn't work for cross compiling
Date: Sun, 30 Mar 2025 20:30:56 +0000
Message-ID: <394625.c2764732847@nixpkgs.nixlore.dev>
In-Reply-To: <394625@nixpkgs.nixlore.dev>
References: <394625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394625#issuecomment-2764732847
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But you should be able to build a `pnpm.fetchDeps` without too much trouble, even for cross-compiled packages.
Perhaps the easiest way to test this is to add `passthru.pnpmDeps = pnpmDeps` to readest. You shouldn't need to compile much to build `readest.pnpmDeps` then, *if this issue were fixed already*. At the moment it will try to build & use a host pnpm, which obviously doesn't work.
