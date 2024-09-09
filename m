From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Mon, 09 Sep 2024 10:02:30 +0000
Message-ID: <277531.c2337680176@nixpkgs.nixlore.dev>
In-Reply-To: <277531@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#issuecomment-2337680176
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is a debate about the module implements of this package, maybe we can merge the package itself in another pr first? The xdg-desktop-portal-termfilechooser supports config in `XDG_CONFIG_HOME`, so we can use it with home-manager at least. The package is really useful for those who prefer terminal file manager.
