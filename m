From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prevent Brave browser to request autoupdate
Date: Thu, 15 Feb 2024 12:30:15 +0000
Message-ID: <289020.c1946004875@nixpkgs.nixlore.dev>
In-Reply-To: <289020@nixpkgs.nixlore.dev>
References: <289020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289020#issuecomment-1946004875
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, this is much less relevant, but all icons are missing from the package.

The icons are there. They are symlinks to the `/nix/store/<hash>-brave-<version>/opt` directory.
