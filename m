From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The default java version in nixpkgs is EOL and insecure.
Date: Sat, 03 Feb 2024 20:28:02 +0000
Message-ID: <280901.c1925447639@nixpkgs.nixlore.dev>
In-Reply-To: <280901@nixpkgs.nixlore.dev>
References: <280901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280901#issuecomment-1925447639
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also JavaFX that is even more out of date and probably insecure. I made it optional so it is not used by default, but some derivations override it and they're also insecure because of this fact.

> Java seems to lack an active maintainer in Nixpkgs, which is a bit concerning. If someone doesn't beat me to it, I can make a PR to bump the default version.

Yes, bumping Java versions is really annoying nowadays and there is no active maintainer. There are many versions to keep track: all LTS versions (8, 11, 17 and 21), whatever versions that are not LTS but still have updates, and also mark as EOL deprecated versions.

I think creating an update script and having OfBorg update it could result in faster updates, but ideally we still need a proper maintainer for the times when updating the version needs more attention.

The issue of creating an update script though is that I never found a good way to get the GA versions, so I rely by manually going to AdoptiumJDK website and trying to match whatever version they have as release as the newest.
