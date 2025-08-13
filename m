From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.86.0 -> 1.87.0
Date: Wed, 13 Aug 2025 18:50:10 +0000
Message-ID: <407444.c3185091898@nixpkgs.nixlore.dev>
In-Reply-To: <407444@nixpkgs.nixlore.dev>
References: <407444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407444#issuecomment-3185091898
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the case of Fractal, they upgraded to the newer version of matrix-rust-sdk which depends on 1.88, but is where the important security fixes come in. So no, there's not really a trivial way to just backport the security fix.

Hmm yes, it's annoying that we don't have a good way to patch dependencies.

***

Anyway, if you do need to backport a rustc, look at past Firefox backports, I guess.
