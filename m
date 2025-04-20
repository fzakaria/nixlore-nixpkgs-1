From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: 2.7.6 -> 2.8
Date: Sun, 20 Apr 2025 10:40:39 +0000
Message-ID: <398071.c2817108857@nixpkgs.nixlore.dev>
In-Reply-To: <398071@nixpkgs.nixlore.dev>
References: <398071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398071#issuecomment-2817108857
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update exposed a few failures in derivations that have compressed files in derivations:
- [x] `libofa`: https://github.com/NixOS/nixpkgs/pull/400309

The problem ended up being not so popular.
