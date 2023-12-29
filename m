From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pinentry: drop gtk2"
Date: Fri, 29 Dec 2023 03:14:33 +0000
Message-ID: <276143.c1871697488@nixpkgs.nixlore.dev>
In-Reply-To: <276143@nixpkgs.nixlore.dev>
References: <276143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276143#issuecomment-1871697488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless gtk2 itself is removed from nixpkgs I don't see why this shouldn't continue to be available

It is just no longer available as a default, you can still explicitly opt into this.
Also removing gtk2 in one go is near impossible and a pretty huge task, so we need to start somewhere and default options and dead software are a pretty good start.

> if it is a bottleneck for builds then a separate derivation could be provided as a middle-ground solution instead.

I don't think we need to go that way. gpg pinentry is pretty small and pretty fast built.
