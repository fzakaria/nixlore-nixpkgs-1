From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak NixOS service makes some apps fail to open URLs
Date: Fri, 29 Nov 2024 00:52:58 +0000
Message-ID: <359951.c2506898179@nixpkgs.nixlore.dev>
In-Reply-To: <359951@nixpkgs.nixlore.dev>
References: <359951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359951#issuecomment-2506898179
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Duplicate of #189851
> 
> You need to make sure you import necessary environment variables into your activation environment.

I'm not quite sure. Because Spotify is installed as a Nix package, so it seems weird to me why flatpak is involved on opening a link from there. But maybe I lack some information about how flatpak works on NixOS.
