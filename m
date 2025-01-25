From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: update to qt6, add darwin
Date: Sat, 25 Jan 2025 18:39:10 +0000
Message-ID: <376565.c2614060678@nixpkgs.nixlore.dev>
In-Reply-To: <376565@nixpkgs.nixlore.dev>
References: <376565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376565#issuecomment-2614060678
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also prefer this pattern but seem to recall being asked to do things this way in a different review. Happy to make that change!

The argument against doing so is that it's more awkward to override for newer versions, e.g. overriding to qt7 would be `qt6 = pkgs.qt7`. I'm generally swayed to leave an entry in all-packages for most things, but in the case of the complexity of QT though, I doubt it's really feasible to override to the next major version anyway. In this case, I think the benefit of avoiding an awkward override is outweighed by the cleanness of removing from all-packages. :) And since I'm listed as the maintainer here, I'll go with mine (and your) preference.
