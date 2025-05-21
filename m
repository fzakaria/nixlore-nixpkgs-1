From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embellish: init at 0.4.7
Date: Wed, 21 May 2025 13:36:07 +0000
Message-ID: <409238.r2857769761@nixpkgs.nixlore.dev>
In-Reply-To: <409238@nixpkgs.nixlore.dev>
References: <409238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409238#pullrequestreview-2857769761
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package name should just be `embellish`, not `gnome-embellish` because we only name packages by gnome official team, and gnome circle, if we are forced to. I've never seen something like `embellish-gnome`.

And the whole point of this program is downloading some nerd fonts, but we already have a `nerd-fonts` package set for all official ones and we are still packaging unofficial ones. So I don't think you'll need this program if you are using Nix.
