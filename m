From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: replace SDL with SDL_compat
Date: Thu, 20 Mar 2025 22:56:15 +0000
Message-ID: <389106.c2741841311@nixpkgs.nixlore.dev>
In-Reply-To: <389106@nixpkgs.nixlore.dev>
References: <389106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389106#issuecomment-2741841311
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this change regressed the `powermanga` build in` staging-next`. Proposed a trivial change to fix it as:
- https://github.com/NixOS/nixpkgs/pull/391687
