From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: fix cross compilation to musl
Date: Wed, 08 May 2024 14:59:20 +0000
Message-ID: <310050.c2100786770@nixpkgs.nixlore.dev>
In-Reply-To: <310050@nixpkgs.nixlore.dev>
References: <310050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310050#issuecomment-2100786770
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure won't even try if it's cross compiling (which is the same reason we can't use canExecute)
