From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee, libgda, zile: fix compiling with clang
Date: Sat, 14 Sep 2024 18:46:22 +0000
Message-ID: <341109.c2351102679@nixpkgs.nixlore.dev>
In-Reply-To: <341109@nixpkgs.nixlore.dev>
References: <341109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341109#issuecomment-2351102679
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trofi: What about zile which needs the same change?

Great catch! Not sure how I missed it. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/341899
