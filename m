From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: add windows to supported platforms
Date: Tue, 20 Feb 2024 04:22:41 +0000
Message-ID: <290087.c1953466041@nixpkgs.nixlore.dev>
In-Reply-To: <290087@nixpkgs.nixlore.dev>
References: <290087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290087#issuecomment-1953466041
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What platform are you aiming for? Have you tried extending `meta.platforms` on libpsl to include it? Because interactive curl usage without libpsl can be problematic.

https://daniel.haxx.se/blog/2024/01/10/psl-in-curl/
