From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-theme-extra: depends on both gtk2 and gtk3
Date: Thu, 04 Jan 2024 17:02:34 +0000
Message-ID: <277944.c1877453604@nixpkgs.nixlore.dev>
In-Reply-To: <277944@nixpkgs.nixlore.dev>
References: <277944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277944#issuecomment-1877453604
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the context of really trying to get rid of gtk2, and `gnome-themes-extra` having support for building just with gtk3 this seems like a good idea to default to building without gtk2. That said, should we be including this with gnome by default at all? It seems like everything it provides that's still even vaguely relevant is not really meant to be supported.
