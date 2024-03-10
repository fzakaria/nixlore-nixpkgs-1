From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 17:02:30 +0000
Message-ID: <292993.c1987295368@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1987295368
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, I think it should be possible to fix the issue with the other rename by `callPackage`ing `postgresql/generic.nix` in the first commit, right?

> We could make the first of the two commits evaluate properly, if we'd move everything in `ext/` into `ext/ext/` - and then move them back on the next commit.

I made both changes in the last push. The package will ~~not~~now evaluate correctly on every single commit.
