From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "libreoffice: Add meta.mainProgram"
Date: Tue, 30 Jul 2024 20:09:40 +0000
Message-ID: <331143.r2208590651@nixpkgs.nixlore.dev>
In-Reply-To: <331143@nixpkgs.nixlore.dev>
References: <331143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331143#pullrequestreview-2208590651
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I concur with @JohnRTitor that the `libreoffice` "launcher" program should be considered the main program because that's what you'd expect to see and it's a jumping off point for all the other programs contained in the package.

It's similar to `busybox` in this regard and that was also discussed in the original PR.

I also think that not violating the principle of least surprise should take precedent over any other "rule". `nix run nixpkgs#libreoffice` not opening this launcher would be surprising IMHO.
