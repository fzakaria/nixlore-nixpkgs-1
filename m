From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Davinci Resolve missing Wayland plugins
Date: Sun, 15 Sep 2024 03:45:55 +0000
Message-ID: <341634.c2351342651@nixpkgs.nixlore.dev>
In-Reply-To: <341634@nixpkgs.nixlore.dev>
References: <341634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341634#issuecomment-2351342651
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't use any of our own qt plugins in DaVinci resolve https://github.com/NixOS/nixpkgs/blob/d046abc67736e6f5bc86f796f9fdb4a40a98bf68/pkgs/applications/video/davinci-resolve/default.nix#L251 only its own plugins so I assume upstream should be shipping their own qtwayland?

Locally you can add qtwayland to the var and test
