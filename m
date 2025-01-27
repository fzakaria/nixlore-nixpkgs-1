From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 11:21:50 +0000
Message-ID: <282798.r2575168194@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#pullrequestreview-2575168194
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~There are packages that use two different crates from the same git repo with the same gitSha. I don't remember which packages, but I've seen them.
So, in those cases there would be key duplications in the source definitions. (Which, I think, would cause toml parsing errors)~~

Edit: I was wrong, sorry!
*It looks like I don't even remember how the code worked... even though I wrote it :/*
