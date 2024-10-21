From: "g-libardi" <g-libardi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Re-add linux-wallpaperengine
Date: Mon, 21 Oct 2024 16:59:07 +0000
Message-ID: <348135.c2427251137@nixpkgs.nixlore.dev>
In-Reply-To: <348135@nixpkgs.nixlore.dev>
References: <348135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348135#issuecomment-2427251137
X-GitHub-Login: g-libardi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I apologize if this isn’t the appropriate place, but I couldn’t find a discussion regarding Wallpaper Engine. If anyone is interested in using the version from the pull request before it's approved, you can do so with the following command:

`nix profile install github:NixOS/nixpkgs/563f07d52d6ec4a48f1e0fa008194d00d99ea2cf#linux-wallpaperengine`

This works with the experimental Nix CLI, and the link should also function within Nix files when used with the appropriate function.
