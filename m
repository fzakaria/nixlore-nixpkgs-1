From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] canon-cups-ufr2: 5.70 -> 5.90
Date: Wed, 28 Aug 2024 21:02:24 +0000
Message-ID: <338021.r2267263552@nixpkgs.nixlore.dev>
In-Reply-To: <338021@nixpkgs.nixlore.dev>
References: <338021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338021#pullrequestreview-2267263552
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Unfortunately, Canon removed the archive for version 5.70 from their servers, so the build now fails on 24.05. 5.90 still builds, so it would help to backport this update.

Result of `nixpkgs-review pr 338021` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- canon-cups-ufr2

Reviewed-by: lluchs <lluchs@users.noreply.github.com>
