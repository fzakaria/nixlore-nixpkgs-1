From: "TudbuT" <TudbuT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deadd-notification-center
Date: Fri, 16 May 2025 02:41:15 +0000
Message-ID: <407249.c2885488767@nixpkgs.nixlore.dev>
In-Reply-To: <407249@nixpkgs.nixlore.dev>
References: <407249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407249#issuecomment-2885488767
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware, but the breakage in ConfigFile is that a dependency is the wrong version in nixpkgs, which won't fix itself and theres no maintainers for that, so i assumed asking the software that uses it makes sense. I'm not familiar enough with haskell and its nix systems unfortunately
