From: "alikindsys" <alikindsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Fri, 06 Sep 2024 17:02:32 +0000
Message-ID: <340125.c2334473630@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2334473630
X-GitHub-Login: alikindsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed that the change from Squirrel to Velopack would lead to at least one hotfix being pushed to fix bugs caused by it, and so far I was able to track:

- https://github.com/ppy/osu/issues/29730
- https://github.com/ppy/osu/issues/29722
- https://github.com/ppy/osu/issues/29719

So we're pretty much guaranteed a `906.2` or a `90X.1` version to test if the new autoupdater breaks NixOS. We should wait that out and test it, since it *could* break if it tried to modify `/nix` and that would be a worse experience then having a slightly outdated version.
