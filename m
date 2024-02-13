From: "unrealhoang" <unrealhoang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-utils on aarch64-apple-darwin
Date: Tue, 13 Feb 2024 07:35:00 +0000
Message-ID: <288468.c1940595551@nixpkgs.nixlore.dev>
In-Reply-To: <288468@nixpkgs.nixlore.dev>
References: <288468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288468#issuecomment-1940595551
X-GitHub-Login: unrealhoang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 it's a dependency of `alacritty` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/terminal-emulators/alacritty/default.nix#L86), before the `xdg-utils` commit v1.2.0, it worked. I also updated the build log in the issue description.
