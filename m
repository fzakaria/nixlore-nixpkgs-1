From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colord: 1.4.6 -> 1.4.7
Date: Sun, 11 Feb 2024 17:28:48 +0000
Message-ID: <283184.c1937816495@nixpkgs.nixlore.dev>
In-Reply-To: <283184@nixpkgs.nixlore.dev>
References: <283184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283184#issuecomment-1937816495
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it might be the `colord` itself after all. The suspect: https://github.com/hughsie/colord/commit/d7352455075f6a6eb32e7d256dadb436cbd15ae8
