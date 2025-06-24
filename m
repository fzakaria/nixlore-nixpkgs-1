From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] Firefox: 139.0.4 -> 140.0; 128.11.0esr -> 128.12.0esr
Date: Tue, 24 Jun 2025 15:48:46 +0000
Message-ID: <419526.c3001027955@nixpkgs.nixlore.dev>
In-Reply-To: <419526@nixpkgs.nixlore.dev>
References: <419526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419526#issuecomment-3001027955
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `.#firefox` on the community builder too. I've noticed during the build that the hash of the input with clang (encoded in the nix store path) was different from what you shared above. Could it be you ran with a slightly different branch?

(I can also confirm that `.#firefox-esr-128` builds fine on `aarch64-darwin` too.)

Regardless, I think it's ok to merge this.
