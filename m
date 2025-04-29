From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.7.2 -> 1.8.0
Date: Tue, 29 Apr 2025 19:43:25 +0000
Message-ID: <402752.r2804808453@nixpkgs.nixlore.dev>
In-Reply-To: <402752@nixpkgs.nixlore.dev>
References: <402752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402752#pullrequestreview-2804808453
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch seems good, the only goal of the patch is to remove the libdata special case that stores pkgconfig files somewhere nixpkgs can't find them.

Reviewed-by: rhelmot <rhelmot@users.noreply.github.com>
