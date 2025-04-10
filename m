From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.1
Date: Thu, 10 Apr 2025 18:54:16 +0000
Message-ID: <397773.r2758010955@nixpkgs.nixlore.dev>
In-Reply-To: <397773@nixpkgs.nixlore.dev>
References: <397773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397773#pullrequestreview-2758010955
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Version `1.8.1` has an issue when building with TBB due to a malformed CFLAG from pkg-config.

The issue was fixed in https://github.com/BLAKE3-team/BLAKE3/pull/463 but is not yet in release.

I think we should wait for that and for that and the following issues to be resolved:

- https://github.com/BLAKE3-team/BLAKE3/pull/464
- https://github.com/BLAKE3-team/BLAKE3/pull/468 (allows MinGW cross-compiles to build with TBB)
