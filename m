From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomacs-qt6: init (master + plugins)
Date: Sun, 01 Dec 2024 16:49:59 +0000
Message-ID: <359160.c2510002451@nixpkgs.nixlore.dev>
In-Reply-To: <359160@nixpkgs.nixlore.dev>
References: <359160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359160#issuecomment-2510002451
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refactored the whole thing with a much better paradigm (I learnt that when doing `freecad-qt6`), i.e. parametrise the `package.nix` to choose the Qt version and just add overridden variants in `all-packages`.
If there's no compelling reason to offer a version without plugins, we could also remove withPlugins logic and include them per default. (It's already the default now for the Qt6 version)
