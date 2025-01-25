From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: update to qt6, add darwin
Date: Sat, 25 Jan 2025 18:31:43 +0000
Message-ID: <376565.r2574067943@nixpkgs.nixlore.dev>
In-Reply-To: <376565@nixpkgs.nixlore.dev>
References: <376565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376565#pullrequestreview-2574067943
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if we used `qt6` from top-level in the package, instead of passing all the subpackages individually. That allows removing from all-packages with the move to by-name. Similar to some of the work in #367387. Unfortunately, I stalled out on that one due to build failures in the upgrade.

Would you be willing to include argument changes and move to by-name, similar to above?
