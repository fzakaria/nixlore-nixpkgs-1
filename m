From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wlroots
Date: Wed, 27 Mar 2024 03:45:07 +0000
Message-ID: <299270.c2021869231@nixpkgs.nixlore.dev>
In-Reply-To: <299270@nixpkgs.nixlore.dev>
References: <299270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299270#issuecomment-2021869231
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nix-community/nixpkgs-wayland/blob/63ec93a0528b43b63b8d2bbddb436e4a2ef6d068/pkgs/wlroots/default.nix#L15


fetchpatch was introduced to remove a `conflicting-patch`, which is actually no longer needed.
