From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/documentation: meta.doc for custom modules does not work anymore
Date: Sat, 31 May 2025 16:15:37 +0000
Message-ID: <412451.c2925395355@nixpkgs.nixlore.dev>
In-Reply-To: <412451@nixpkgs.nixlore.dev>
References: <412451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412451#issuecomment-2925395355
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think disabling redirects will be the most straightforward fix, I don't see many use cases for them outside of the official NixOS manual.

If somebody wants to use redirects, we can always add an option for extra redirects later.
