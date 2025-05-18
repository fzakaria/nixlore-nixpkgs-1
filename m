From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: use . instead of glob pattern for copying source
Date: Sun, 18 May 2025 23:34:18 +0000
Message-ID: <408195.c2889276018@nixpkgs.nixlore.dev>
In-Reply-To: <408195@nixpkgs.nixlore.dev>
References: <408195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408195#issuecomment-2889276018
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we assume that under no circumstance will `$out/src` exist already, then it's fine.

We probably can in this case, but happy to leave as is to avoid this behavior.
