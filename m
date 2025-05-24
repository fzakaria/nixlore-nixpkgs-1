From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verapdf: 1.26.4 -> 1.26.5
Date: Sat, 24 May 2025 12:33:10 +0000
Message-ID: <390112.c2906809594@nixpkgs.nixlore.dev>
In-Reply-To: <390112@nixpkgs.nixlore.dev>
References: <390112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390112#issuecomment-2906809594
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently verapdf fails to build due to a hash mismatch for the maven dependencies. After conducting a quick bisection, I found that the last update of verapdf ([1.26.2 -> 1.26.4](https://github.com/NixOS/nixpkgs/pull/370610)) appears to be the source of the issue. This is peculiar, as the hash worked perfectly fine when it was initially updated.

I landed here upon investigating the broken build on hydra (#ZurichZHF); I so guess this technically also works towards #403336. By now, it'd need a backport to 25.05, though.
