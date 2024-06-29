From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 13:13:56 +0000
Message-ID: <272380.c2198186056@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2198186056
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * SRI (rather than sha256) hashes are possible, but it would require a bit of effort to update all 30 packages' lockfiles again. If I get a second opinion about how a switch would be worth it, I can do it.

Maybe best of both worlds is to support both styles, but write SRI and let the lock files improve as they're updated later? You could regenerate one lock file to show that it all still works.
