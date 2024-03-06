From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] s2n-tls: 1.3.56 -> 1.4.5
Date: Wed, 06 Mar 2024 15:58:32 +0000
Message-ID: <289328.c1981201914@nixpkgs.nixlore.dev>
In-Reply-To: <289328@nixpkgs.nixlore.dev>
References: <289328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289328#issuecomment-1981201914
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully built s2n-tls and s2n-tls.passthru.tests (nix) for all default systems (for Darwin it required building rustc and cargo without sandboxing, everything else was built with sandbox).

I'm running nixpkgs-review on this PR now, not sure I'll finish it in reasonable time for review, but I do not see any massive breakages.
