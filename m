From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colord: 1.4.6 -> 1.4.7
Date: Sun, 11 Feb 2024 21:38:25 +0000
Message-ID: <283184.c1937879022@nixpkgs.nixlore.dev>
In-Reply-To: <283184@nixpkgs.nixlore.dev>
References: <283184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283184#issuecomment-1937879022
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace` said `colord` failed to write to a read-only filesystem. I think it's a bug in `NixOS` `colord` module.

Proposed the possible fix as:
- https://github.com/NixOS/nixpkgs/pull/288142

As it's a module change we can quickly get it to `master`.
