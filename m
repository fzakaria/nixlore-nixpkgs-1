From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dynarmic: init at 6.7.0-unstable-2025-03-16; azahar: use system dynarmic, fix darwin build
Date: Sat, 19 Jul 2025 12:43:46 +0000
Message-ID: <422983.c3092332333@nixpkgs.nixlore.dev>
In-Reply-To: <422983@nixpkgs.nixlore.dev>
References: <422983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422983#issuecomment-3092332333
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `dynarmic` should now build on darwin but I haven't tested whether azahar works

I haven't separated the linux-only dependencies, so it doesn't build. If anyone is able to provide support for azahar on darwin, it would be much appreciated.
