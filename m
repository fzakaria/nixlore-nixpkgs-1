From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee, libgda, zile: fix compiling with clang
Date: Fri, 13 Sep 2024 20:37:03 +0000
Message-ID: <341109.c2350119143@nixpkgs.nixlore.dev>
In-Reply-To: <341109@nixpkgs.nixlore.dev>
References: <341109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341109#issuecomment-2350119143
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the eval on `gcc`-based systems. Proposed `libgda` fix as:
- https://github.com/NixOS/nixpkgs/pull/341664
