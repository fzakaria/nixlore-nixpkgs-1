From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: revert switch to spng
Date: Wed, 04 Jun 2025 15:09:06 +0000
Message-ID: <413682.c2940405436@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682#issuecomment-2940405436
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also drafted, now that the original intention of the upstream commit is clearer than before. The goal is to fix the build, not break user setups. If this does indeed impact compatibility (which, i can't confirm or reproduce - there are no linked issue reports upstream or anywhere) then this is not the correct fix.

I'd *like* to switch to `libpng` though - anything but spng if it is dead.
