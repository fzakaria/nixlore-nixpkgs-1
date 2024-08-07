From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Wed, 07 Aug 2024 19:17:05 +0000
Message-ID: <332780.c2274178948@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2274178948
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another issue with Nextcloud apps: you have to manually find out which license they use. Yes, there's a metadata field in the `appinfo.xml`, but it's worthless for us, because most app authors fail to differentiate between *Only and *Later (that's a common theme for the GPL family of licenses).

Also, I don't consider this too critical since there are at least three ways of installing apps into Nextcloud:
* use `fetchNextcloudAPp` yourself
* do it imperatively via the appstore (or whatever else it's called)
* I think the upstream nc4nix automatically generates all of the apps

Finally, nobody has stepped up to do that (and maintain the stuff!).
