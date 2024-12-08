From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Sun, 08 Dec 2024 21:20:38 +0000
Message-ID: <362297.r2487282858@nixpkgs.nixlore.dev>
In-Reply-To: <362297@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#pullrequestreview-2487282858
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

BTW the fixup commit should be squashed into the main commit and main commit should be rebased to *after* the maintainer commit

In the end you should have:
* `maintainers: add onahp`
* `yao-pkg: init at 6.1.1`

Reviewed-by: pluiedev <pluiedev@users.noreply.github.com>
