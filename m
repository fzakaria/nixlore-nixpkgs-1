From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/freebsd: fixes from staging
Date: Fri, 27 Jun 2025 00:16:57 +0000
Message-ID: <415174.c3010808846@nixpkgs.nixlore.dev>
In-Reply-To: <415174@nixpkgs.nixlore.dev>
References: <415174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415174#issuecomment-3010808846
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed these problems when working on #414321 and #414573. You might want to merge `master` into `staging-next` to double check that I didn't cause any further breakage with those.

libiconv seems to be broken on freebsd, looks like it may have been caused by https://github.com/NixOS/nixpkgs/pull/414573.
