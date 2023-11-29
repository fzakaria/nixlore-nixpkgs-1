From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin, jellyfin-web: 10.8.12 -> 10.8.13
Date: Wed, 29 Nov 2023 18:18:29 +0000
Message-ID: <270945.r1755933257@nixpkgs.nixlore.dev>
In-Reply-To: <270945@nixpkgs.nixlore.dev>
References: <270945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270945#pullrequestreview-1755933257
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review passes, NixOS test passes. Thanks!

I've put the `backport release-23.05` tag, but it won't apply cleanly because we forgot to backport the 10.8.12 update.

@JulienMalka do you mind backporting manually #268603 as well as this one to 23.05?

---

Result of `nixpkgs-review pr 270945` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- jellyfin
- jellyfin-media-player
- jellyfin-web

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
