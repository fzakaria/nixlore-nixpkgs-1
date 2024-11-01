From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox WASM stuff does not build with LLVM 19
Date: Fri, 01 Nov 2024 01:43:01 +0000
Message-ID: <352724.c2451136288@nixpkgs.nixlore.dev>
In-Reply-To: <352724@nixpkgs.nixlore.dev>
References: <352724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352724#issuecomment-2451136288
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I’m stumped. That LLVM commit that is so very obviously what fixes this problem is in fact in our current LLVM 19. And even after bumping to 19.1.3 it still fails with the same error. I have no idea what’s going on.
