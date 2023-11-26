From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Avoid some list allocations in check-meta when checking licenses
Date: Sun, 26 Nov 2023 08:47:48 +0000
Message-ID: <269782.c1826725413@nixpkgs.nixlore.dev>
In-Reply-To: <269782@nixpkgs.nixlore.dev>
References: <269782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269782#issuecomment-1826725413
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a quest to find more systemic ways to do these optimizations: could singleton lists be special cased in the interpreter to improve performance?
