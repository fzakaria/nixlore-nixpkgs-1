From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ray: 2.32.0 -> 2.33.0
Date: Tue, 06 Aug 2024 21:48:24 +0000
Message-ID: <330006.c2272209374@nixpkgs.nixlore.dev>
In-Reply-To: <330006@nixpkgs.nixlore.dev>
References: <330006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330006#issuecomment-2272209374
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change in `optional-dependencies` broke the eval of `pypy27Packages.kserve.dependencies`. Proposed possible fix as:
- https://github.com/NixOS/nixpkgs/pull/332839
