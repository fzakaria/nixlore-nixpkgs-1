From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _0xproto: init at 1.300
Date: Thu, 07 Dec 2023 05:40:42 +0000
Message-ID: <263351.r1769231190@nixpkgs.nixlore.dev>
In-Reply-To: <263351@nixpkgs.nixlore.dev>
References: <263351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263351#pullrequestreview-1769231190
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] <del>executables tested on `x86_64-linux`</del>
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

Result of `nixpkgs-review pr 263351` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- _0xproto

Looks good to me :+1:

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
