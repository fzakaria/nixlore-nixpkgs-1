From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Fri, 26 Jan 2024 19:37:48 +0000
Message-ID: <283874.r1846410872@nixpkgs.nixlore.dev>
In-Reply-To: <283874@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#pullrequestreview-1846410872
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The update script needs some adjustments to support darwin platforms:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/tor-browser/update.nix

Also, would you be interested in adding darwin support for `tor-browser` as well?
These days the package is very similar (it used to be quite different).
