From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: fix `optional-dependencies.all` eval
Date: Sat, 19 Apr 2025 09:09:48 +0000
Message-ID: <399997.c2816623347@nixpkgs.nixlore.dev>
In-Reply-To: <399997@nixpkgs.nixlore.dev>
References: <399997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399997#issuecomment-2816623347
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would require manual attribute listing for `all =`, no? At which point it should not matter if it's `rec` or `fix`.
