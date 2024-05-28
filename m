From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contributors for catppucin, why cant you just agree on a default across packages?
Date: Tue, 28 May 2024 12:26:08 +0000
Message-ID: <298926.c2135091805@nixpkgs.nixlore.dev>
In-Reply-To: <298926@nixpkgs.nixlore.dev>
References: <298926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2135091805
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @keenanweaver.

But also the issue was that we relied on colloid gtk so we did not have an awful amount of flexibility when it came to file names. This should be fixed since we now have implemented our own build system, and now https://github.com/NixOS/nixpkgs/pull/315143 that update is coming to nix, but that will change it again... `-dark` this time. At least for gtk. And with an update for catppuccin-cursors, https://github.com/NixOS/nixpkgs/pull/315310, we should have the flexibility to do something similar to gtk too.

As of this change it shouldn't change again. So I believe this issue can be closed.
