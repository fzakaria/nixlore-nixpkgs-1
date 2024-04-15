From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: mark broken on darwin
Date: Mon, 15 Apr 2024 01:40:02 +0000
Message-ID: <303974.c2054288654@nixpkgs.nixlore.dev>
In-Reply-To: <303974@nixpkgs.nixlore.dev>
References: <303974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303974#issuecomment-2054288654
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, `apksigcopier` only has an optional dependency on `apksigner`. It's still quite useful w/o it. Of course nix doesn't have those. But maybe it's better to build it w/o `apksigner` on darwin instead of completely disabling it there, even if that means it will have slightly less functionality?

Oh cool, in that case I made it check if it is available on the host platform (the one being built for) and if not, omit it.
