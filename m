From: "kidanger" <kidanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: change data dir priorities
Date: Sun, 06 Oct 2024 17:53:07 +0000
Message-ID: <282139.c2395524785@nixpkgs.nixlore.dev>
In-Reply-To: <282139@nixpkgs.nixlore.dev>
References: <282139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282139#issuecomment-2395524785
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, you actually want to embed only a subset of projdata in a docker image, am I right? I guess it's for saving space?

Yes, I want to add some data to the default `${proj}/share/proj` folder, but not bring all of proj-data because of space reasons.

> In short, I think that what's missing from the packaging standpoint is actually an argument in the proj derivation. Would that fix your issue?

Indeed, it would solve the issue quite cleanly.
