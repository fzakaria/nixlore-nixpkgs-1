From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contributors for catppucin, why cant you just agree on a default across packages?
Date: Tue, 28 May 2024 14:38:05 +0000
Message-ID: <298926.c2135399907@nixpkgs.nixlore.dev>
In-Reply-To: <298926@nixpkgs.nixlore.dev>
References: <298926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2135399907
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've just changed the suffix again for the GTK package in response to a GTK3 bug. This should not break nix builds, but may impact downstream users. This is because GTK3 has obscene semantics with respect to how themes load, seemingly `-dark` makes the theme inapplicable to GTK3 apps, for whatever reason. 

Context: https://github.com/catppuccin/gtk/pull/261
