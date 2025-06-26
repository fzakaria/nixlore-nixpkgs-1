From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rutabaga_gfx: 0.1.2 -> 0.1.6
Date: Thu, 26 Jun 2025 22:19:52 +0000
Message-ID: <419860.c3010324132@nixpkgs.nixlore.dev>
In-Reply-To: <419860@nixpkgs.nixlore.dev>
References: <419860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419860#issuecomment-3010324132
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, it depends on sdlSupport which is disabled by default on Darwin. QEMU is always very few rebuilds according to OfBorg, though, because it doesn't take into account that it has to rebuild every test.
