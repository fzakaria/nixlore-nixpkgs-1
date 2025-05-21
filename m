From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embellish: init at 0.4.7
Date: Wed, 21 May 2025 14:05:50 +0000
Message-ID: <409238.c2898099590@nixpkgs.nixlore.dev>
In-Reply-To: <409238@nixpkgs.nixlore.dev>
References: <409238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409238#issuecomment-2898099590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package name should just be `embellish`

Change applied. 

> And the whole point of this program is downloading some nerd fonts,

Not only that, it also can list out nerd fonts and allow the user to preview them (much like how it's done in the [nerd fonts website](https://www.nerdfonts.com/font-downloads). It can also interactively install and uninstall fonts which bypasses the need for the user to  `nixos-rebuild` or use the community's `home-manager rebuild` to evaluate different fonts.

It also has a mechanism which ensures that font versions are always up to date and will download the latest available update on startup. It also allows for reading out the details of the font license within the app. If a nerd font were to be updated on nixpkgs, it would require the user to update their nixpkgs and rebuild their configuration to apply. 

I see this app's niche as allowing the user to explore many different nerd font offerings at a time quickly trying and testing them out ad-hoc before committing to it in their Nix configuration. I believe this package would complement NixOS rather than be redundant. 

These uses are written out in the `meta.longDescription` as well.
