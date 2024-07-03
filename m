From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: remove all cargoSha256 usage
Date: Wed, 03 Jul 2024 13:23:34 +0000
Message-ID: <323983.c2206070299@nixpkgs.nixlore.dev>
In-Reply-To: <323983@nixpkgs.nixlore.dev>
References: <323983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323983#issuecomment-2206070299
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I am not sure if it's worth the rebuilding effort. Improvements like this can come atomically, like when updating that specific package.

Most of the time it won't make a difference because something else in staging will have caused the rust toolchain to rebuild from source anyway.
