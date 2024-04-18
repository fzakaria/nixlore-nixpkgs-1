From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkjson: init at 0.4.0
Date: Thu, 18 Apr 2024 15:16:25 +0000
Message-ID: <305068.c2064190051@nixpkgs.nixlore.dev>
In-Reply-To: <305068@nixpkgs.nixlore.dev>
References: <305068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305068#issuecomment-2064190051
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean that hierarchy is cursed either way …

I guess the `haskell/misc` folder is more for Haskell specific stuff, so it seems not to fit.

I guess in truth I would prefer all non-hackage-packages to live in the same subfolder. Seeing that all other packages are supposed to move to pkgs/by-name, we ideally hat something like pkgs/haskell/by-name.

But at this point this tool seems similar to `jq`? So maybe `development/tools`?
