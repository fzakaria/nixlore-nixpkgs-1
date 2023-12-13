From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Wed, 13 Dec 2023 14:30:39 +0000
Message-ID: <273942.c1854023765@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1854023765
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So what's the downside of keeping things flexible, open, and extensible for those who want to experiment?

I believe it already is even more flexible by different means, which cause less trouble for you and other users down the road.

> Do we really want to lock things down to the point where you need to fork the repo in order to add a function to lib?

If `lib` is just `lib`, everywhere, that's a lot easier to understand than everyone having their own customizations that may or may not be composable, and may or may not be propagated to other components, where they may or may not cause problems. It creates a lot of clarity.
