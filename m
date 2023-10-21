From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hifile: init at 0.9.9.5
Date: Sat, 21 Oct 2023 00:14:57 +0000
Message-ID: <261888.r1691021941@nixpkgs.nixlore.dev>
In-Reply-To: <261888@nixpkgs.nixlore.dev>
References: <261888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261888#pullrequestreview-1691021941
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A great first PR. I see you spent at least 2 days on it.

LGTM. It is bwrapped properly, desktop entry and icon looks ok. The binary entrypoint was even renamed to a more ergonomic option.

Its not built from source, but its not available, the license is unfree and source provenance is set. 

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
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

Let me know if you have any objections @SuperSandro2000.
EDIT: sorry for the ping, i just saw the approval. His comment is likely an explanation of why ofborg skipped the build

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
