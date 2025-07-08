From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nixos/amdgpu: add overdrive and ppfeaturemask option
Date: Tue, 08 Jul 2025 13:41:53 +0000
Message-ID: <423337.c3049023972@nixpkgs.nixlore.dev>
In-Reply-To: <423337@nixpkgs.nixlore.dev>
References: <423337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423337#issuecomment-3049023972
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [W]e don't usually backport feature additions but these changes look backwards compatible so I guess it's fine.

To be clear, I do not personally need this change backported, and have no feelings either way. I just noticed that, um, one @JohnRTitor [requested that it be backported](https://github.com/NixOS/nixpkgs/pull/411155#event-17881994961) :).

> We should also add it to 25.05 release notes though.

Sure. Does that need to go to master and then be backported, or should I just amend this commit?
