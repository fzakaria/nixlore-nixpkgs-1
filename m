From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Deadlock when building
Date: Mon, 16 Jun 2025 19:18:14 +0000
Message-ID: <417303.c2977804170@nixpkgs.nixlore.dev>
In-Reply-To: <417303@nixpkgs.nixlore.dev>
References: <417303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417303#issuecomment-2977804170
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was not supposed to close this.

I think the fact that we print nothing is probably a bad behavior, but I also don't want to print anything if everything is fast (like when `nixos-rebuild-ng` is already built).

The only solution I can think is that we print a message in case re-exec is taking a long time.
