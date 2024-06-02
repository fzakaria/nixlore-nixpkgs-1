From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sun, 02 Jun 2024 14:22:07 +0000
Message-ID: <289690.r2092324124@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#pullrequestreview-2092324124
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In short. Adding `packages.nix` file there and using `inherit`s in `all-packages.nix` is probably a good idea. The attribute renames are probably an ok cleanup, though they feel like a bit of bikeshedding churn. The change from `common.nix` to `make-texinfo.nix` with almost no content changes except code layout seems useless to me. Most other code layout changes seem counterproductive, making things IMHO less readable and changing code style from that is common in Nixpkgs.
