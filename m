From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Sat, 03 May 2025 16:57:49 +0000
Message-ID: <399767.c2848711947@nixpkgs.nixlore.dev>
In-Reply-To: <399767@nixpkgs.nixlore.dev>
References: <399767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399767#issuecomment-2848711947
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about not following up on this earlier. When I saw the issue was closed, I thought it might be an issue with the environment and kept my focus on other things.

I checked with `nix-prefetch-git`. I also get `sha256-Uvi2/iZM1AfmBX+05fzNUlfSBSrGw0c3SE1qKyLa2Zo=`. I’m not sure what happened with the hash. I tried some of the previous commits (in case the tag got moved), but their hashes also differ.

Since it has to go through staging either way (because ATF is a dependency of the Darwin bootstrap), I have opened https://github.com/NixOS/nixpkgs/pull/403962 to update ATF to 0.23. Nothing in the changelog appears breaking, so I have also flagged it for backport to 24.11.
