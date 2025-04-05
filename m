From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.71 -> 0.72, iwd: 3.3 -> 3.4
Date: Sat, 05 Apr 2025 05:57:12 +0000
Message-ID: <382128.c2780256964@nixpkgs.nixlore.dev>
In-Reply-To: <382128@nixpkgs.nixlore.dev>
References: <382128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382128#issuecomment-2780256964
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/ChangeLog?h=3.4

More often than not `iwd` raises `ell` dependency as soon as that releases. This `iwd` release is no exception: https://git.kernel.org/pub/scm/network/wireless/iwd.git/commit/?id=ab4fa30c7eb4535b613051d2db543bf61a86b372

UPDATE: https://git.kernel.org/pub/scm/network/wireless/iwd.git/log/configure.ac shows a good summary.
