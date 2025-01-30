From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql84: 8.4.3 -> 8.4.4
Date: Thu, 30 Jan 2025 00:10:20 +0000
Message-ID: <373514.c2623217003@nixpkgs.nixlore.dev>
In-Reply-To: <373514@nixpkgs.nixlore.dev>
References: <373514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373514#issuecomment-2623217003
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo beautiful! Thank you very much for finding those.

Since they're upstream, I realized we can upgrade from 8.4.3 to 8.4.4 which was just released, and includes patches for Clang 19 and more: https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-4.html

After updating to mysql 8.4.4 I ran a successful build on an M1 Mac via `nix-build --keep-failed -A mysql84`
