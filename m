From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Thu, 26 Jun 2025 21:18:17 +0000
Message-ID: <420293.c3010110791@nixpkgs.nixlore.dev>
In-Reply-To: <420293@nixpkgs.nixlore.dev>
References: <420293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420293#issuecomment-3010110791
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The start of the issue has that you're using `Stable (25.05)` while the nix-info section says that you're using `24.11 (Vicuna), 24.11.718610.8eb3b6a2366a`

I checked out the latest 24.11, the commit `8eb3b6a2366a`, the latest 25.05 and even the latest unstable, and on all of them, `calibre` built fine.


Do you have any overlays in your config that might be messing things up?
