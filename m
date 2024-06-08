From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets-unstable: unstable-2024-03-16 -> 2.0.0-unstable-2024-05-25
Date: Sat, 08 Jun 2024 20:09:00 +0000
Message-ID: <318334.r2105931247@nixpkgs.nixlore.dev>
In-Reply-To: <318334@nixpkgs.nixlore.dev>
References: <318334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318334#pullrequestreview-2105931247
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now everything that should build builds again! :+1:
Result of `nixpkgs-review pr 318334` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- beetsPackages.extrafiles
- beetsPackages.extrafiles.dist

  16 packages built:

- beets
- beets-unstable
- beets-unstable.dist
- beets-unstable.doc
- beets-unstable.man
- beets.dist
- beets.doc
- beets.man
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist

Reviewed-by: antonmosich <antonmosich@users.noreply.github.com>
