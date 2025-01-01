From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: Stop propagating dependencies
Date: Wed, 01 Jan 2025 21:53:08 +0000
Message-ID: <368600.c2567157786@nixpkgs.nixlore.dev>
In-Reply-To: <368600@nixpkgs.nixlore.dev>
References: <368600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368600#issuecomment-2567157786
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that caused `poppler` build regression in `staging`. Proposed the possible fix as:
- https://github.com/NixOS/nixpkgs/pull/370052
