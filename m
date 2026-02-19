From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configarr: init at 1.13.4
Date: Thu, 19 Feb 2026 18:22:28 +0000
Message-ID: <402381.r3827686468@nixpkgs.nixlore.dev>
In-Reply-To: <402381@nixpkgs.nixlore.dev>
References: <402381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402381#pullrequestreview-3827686468
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, I've been running configarr from this PR for over half a year now

the only comment I have is that `pnpm.fetchDeps` now has a deprecation warning:

https://github.com/NixOS/nixpkgs/blob/9c47edbb534328c38a08864dbcb76160a1fa352b/pkgs/development/tools/pnpm/generic.nix#L80

which suggests the use of `fetchPnpmDeps`
