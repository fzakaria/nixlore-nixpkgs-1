From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Fri, 16 Feb 2024 17:28:24 +0000
Message-ID: <288841.c1948949994@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1948949994
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I made a great overhaul to the build, essentially I have inited the `pkgs/build-suport/dlang` directory.
- It contains `dub-to-nix`, a helper package to create a lockfile for a dub project. This was inspired by `nuget-to-nix`.
- It also has `makeDubDep`, a function used by the lockfiles.
- And finally it has `buildDubPackage`, which might sets up the builder for usage with `dub`.

It might be better to extract this out into a different PR.
This needs much more testing.
