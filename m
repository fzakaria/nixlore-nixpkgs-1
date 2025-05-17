From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [python3Packages.]uv: Remove dependencies on `cmake` and `pkg-config`
Date: Sat, 17 May 2025 03:02:06 +0000
Message-ID: <407665.c2888004616@nixpkgs.nixlore.dev>
In-Reply-To: <407665@nixpkgs.nixlore.dev>
References: <407665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407665#issuecomment-2888004616
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Prince213 I believe the convention you are referring to is about adding oneself to the maintainer-list.nix, then adding the new handle to the maintainers list of a package. The commit conventions clue in on this by requiring a `maintainers:` prefix, and not specifying the package at all, which would be wrong here.

I still feel that both changing maintainer-list.nix and maintainers of a package should come before any other changes.  But it's not a explicit requirements I think.
