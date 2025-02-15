From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.powernv.boost
Date: Sat, 15 Feb 2025 14:15:17 +0000
Message-ID: <382179.c2660942889@nixpkgs.nixlore.dev>
In-Reply-To: <382179@nixpkgs.nixlore.dev>
References: <382179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382179#issuecomment-2660942889
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect landed on 3aeb9755e933c27809782891cfbed1660894123e `boost: 1.81 -> 1.86`
