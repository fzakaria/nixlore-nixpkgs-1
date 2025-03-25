From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Tue, 25 Mar 2025 13:31:12 +0000
Message-ID: <391950.c2751273888@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2751273888
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> based on the fact that I packaged JIT support a few years ago and made it its own package because of the obscene closure bloat that would've caused.

I know and understand - and we still keep that property with this approach :)
