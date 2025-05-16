From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-graphics: init at 0.15.1
Date: Fri, 16 May 2025 15:50:09 +0000
Message-ID: <407258.c2887101625@nixpkgs.nixlore.dev>
In-Reply-To: <407258@nixpkgs.nixlore.dev>
References: <407258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407258#issuecomment-2887101625
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I am on mobile, so I can't tick all your checks, but will be able to provide more later this evening.

As of the MWE I used `yazi` on images, pdfs and movies and it renders the images or respective thumbnails perfectly fine (with the exception of color correctness, which is afaik a general thing with sixels though).

Previously I also used `nix-shell -p lsix ~/Pictures` in my first tests of my local package.

Can confirm the log message, from both my local and the PR built package.
