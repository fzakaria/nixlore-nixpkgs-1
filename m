From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rastertoezpl: init at 1.1.12
Date: Sat, 25 Jan 2025 08:49:32 +0000
Message-ID: <376411.r2573963991@nixpkgs.nixlore.dev>
In-Reply-To: <376411@nixpkgs.nixlore.dev>
References: <376411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376411#pullrequestreview-2573963991
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Review per https://github.com/NixOS/nixpkgs/tree/0aa475546ed21629c4f5bbf90e38c846a99ec9e9/pkgs#new-packages

##### Reviewed points

Everything tested after cherry-picking the commit onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0aa475546ed21629c4f5bbf90e38c846a99ec9e9).

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license **see below**
- [x] `meta.platforms` is set **see below**
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More:

- [x] Tested `godex-mx20.ppd` by printing into a file: produces output without error
- [x] Tested `godex-ez6250ippd` by printing into a file: produces output without error

##### Possible improvements

(see inline comments)

##### Comments

Besides my inline comments this looks good to me!
