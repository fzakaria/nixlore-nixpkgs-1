From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Wed, 27 Mar 2024 22:38:53 +0000
Message-ID: <284010.c2024104140@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2024104140
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Yes.

I've been using it on my system and it seems to work as expected. I expect upstream will eventually get to writing or generating one of their own, but until then this is a massive improvement over not having a .desktop file at all. The MIME type list is simply cribbed from neovim, we may want to expand that at some point if someone can be bothered to sift through the list of existing MIME types. Or we can just leave it until upstream gets to it.

And if there are no objections I'd also like you to apply the FONTCONFIG_FILE & wayland rpath patch I posted earlier -- those changes were required for me to get it to pass `checkPhase` during build & to launch on Plasma 6 (Wayland) respectively.
