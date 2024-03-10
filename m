From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: the setup hook breaks with `__structuredAttrs = true`
Date: Sun, 10 Mar 2024 20:55:45 +0000
Message-ID: <289037.c1987359376@nixpkgs.nixlore.dev>
In-Reply-To: <289037@nixpkgs.nixlore.dev>
References: <289037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289037#issuecomment-1987359376
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed the same happens for the meson setup hook and `mesonFlags`.
