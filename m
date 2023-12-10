From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hareThirdParty.hare-compress: init at unstable-2023-10-30
Date: Sun, 10 Dec 2023 06:35:24 +0000
Message-ID: <272000.r1773973511@nixpkgs.nixlore.dev>
In-Reply-To: <272000@nixpkgs.nixlore.dev>
References: <272000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272000#pullrequestreview-1773973511
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 272000` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hareThirdParty.hare-compress

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
  * N/A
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

LGTM, just a question: are these files intentional?

* `results/hareThirdParty.hare-compress/src/hare/third-party/compress/flate/+test.ha`
* `results/hareThirdParty.hare-compress/src/hare/third-party/compress/zlib/+test.ha`

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
