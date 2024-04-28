From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser segfaults when saving an image on wayland
Date: Sun, 28 Apr 2024 19:23:40 +0000
Message-ID: <307095.c2081611336@nixpkgs.nixlore.dev>
In-Reply-To: <307095@nixpkgs.nixlore.dev>
References: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2081611336
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Resetting this to the default `(-1, -1)` does fix the issue for Firefox, but not for Tor Browser.

One thing I noticed is that if you set it to `(-1, -1)`, opening a file-chooser in ff (whether in ESR or non-ESR) will set it to whatever size (in my case, `(1200, 900)` or so), but tor browser will overwrite the dconf setting with some absurdly large value instead.
