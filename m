From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -Bprefix to not confuse lib/libc++.so and bin/c++
Date: Tue, 09 Jul 2024 14:46:06 +0000
Message-ID: <317224.c2217925278@nixpkgs.nixlore.dev>
In-Reply-To: <317224@nixpkgs.nixlore.dev>
References: <317224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317224#issuecomment-2217925278
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping. What is this PR waiting on and can it move forward?

I would like this to be merged so that we can drop the patch in haskell.nix. I recently duplicated this work (https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13005) because I was unaware that this had been upstreamed. Similarly, landing this PR would close https://gitlab.haskell.org/ghc/ghc/-/issues/23138. cc @Ericson2314
