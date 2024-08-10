From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.29.0 -> 2.29.1
Date: Sat, 10 Aug 2024 11:17:37 +0000
Message-ID: <333637.r2231421478@nixpkgs.nixlore.dev>
In-Reply-To: <333637@nixpkgs.nixlore.dev>
References: <333637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333637#pullrequestreview-2231421478
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m ofborg.

Result of `nixpkgs-review pr 333637` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dua

I have asked upstream to consider re‐adding the lock file; I’ve found Byron to be very responsive in the past, so hopefully we won’t have to carry this for long. In the meantime, the update process could be made easier and the repository a tiny bit smaller by following the recommendations in the Nixpkgs manual for vendored `Cargo.lock` files.
