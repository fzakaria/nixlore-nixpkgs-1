From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beamPackages.mixRelease: support escript properly
Date: Mon, 05 May 2025 17:08:25 +0000
Message-ID: <404412.r2815487055@nixpkgs.nixlore.dev>
In-Reply-To: <404412@nixpkgs.nixlore.dev>
References: <404412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404412#pullrequestreview-2815487055
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall this looks good to me, but we'll need to skip deps check on the build.
