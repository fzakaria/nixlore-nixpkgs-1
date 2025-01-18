From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: midori-unwrapped
Date: Sat, 18 Jan 2025 23:18:09 +0000
Message-ID: <374354.c2600276391@nixpkgs.nixlore.dev>
In-Reply-To: <374354@nixpkgs.nixlore.dev>
References: <374354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374354#issuecomment-2600276391
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be a good point to drop this package altogether as seemingly upstream switched direction to doing "firefox fork" instead:
https://github.com/midori-browser/core/issues/468
https://github.com/flathub/org.midori_browser.Midori/issues/23
https://github.com/flathub/org.midori_browser.Midori/commit/34b6c5e608579c1267692211d6ab5c911cc8a15f
https://github.com/goastian/midori-desktop
and keeping web browser with no upstream support for 5 years does not seem that great.
