From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sun, 03 Nov 2024 10:35:29 +0000
Message-ID: <352966.c2453377471@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453377471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to take time and I doubt we can make it much faster right now. If nix (lix) was only evaluating in parallel...

You may want to use `nix-eval-jobs` then (or `nix-fast-build` - that already marries it together with `nom`), at the expense of more RAM (but I mean, a reason why I upgraded my laptop's RAM to 40GiB was to be able to evaluate all postgresql tests locally :see_no_evil: )

Thanks a lot!
I'll review it soonish, but it'll take a few days. I already did way more nixpkgs stuff this weekend than I intended.
