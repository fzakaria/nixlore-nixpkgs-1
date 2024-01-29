From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.imake: 1.0.9 -> 1.0.10
Date: Mon, 29 Jan 2024 10:28:01 +0000
Message-ID: <280122.c1914398331@nixpkgs.nixlore.dev>
In-Reply-To: <280122@nixpkgs.nixlore.dev>
References: <280122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280122#issuecomment-1914398331
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! That fails because `xorg.*` hierarchy produces tests for packages with zero modules.

Proposed the fix as https://github.com/NixOS/nixpkgs/pull/284740
