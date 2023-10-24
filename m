From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Tue, 24 Oct 2023 23:36:42 +0000
Message-ID: <262224.r1696081875@nixpkgs.nixlore.dev>
In-Reply-To: <262224@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#pullrequestreview-1696081875
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 262224` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages built:

- groonga
- mecab
- memento
- postgresql11JitPackages.pgroonga
- postgresql11JitPackages.tsja
- postgresql11Packages.pgroonga
- postgresql11Packages.tsja
- postgresql12JitPackages.pgroonga
- postgresql12JitPackages.tsja
- postgresql12Packages.pgroonga
- postgresql12Packages.tsja
- postgresql13JitPackages.pgroonga
- postgresql13JitPackages.tsja
- postgresql13Packages.pgroonga
- postgresql13Packages.tsja
- postgresql14JitPackages.pgroonga
- postgresql14JitPackages.tsja
- postgresql14Packages.pgroonga
- postgresql14Packages.tsja
- postgresqlJitPackages.pgroonga (postgresql15JitPackages.pgroonga)
- postgresqlJitPackages.tsja (postgresql15JitPackages.tsja)
- postgresqlPackages.pgroonga (postgresql15Packages.pgroonga)
- postgresqlPackages.tsja (postgresql15Packages.tsja)
- postgresql16JitPackages.pgroonga
- postgresql16JitPackages.tsja
- postgresql16Packages.pgroonga
- postgresql16Packages.tsja
- python310Packages.fugashi
- python310Packages.fugashi.dist
- python310Packages.ipadic
- python310Packages.ipadic.dist
- python310Packages.mecab-python3
- python310Packages.mecab-python3.dist
- python310Packages.unidic
- python310Packages.unidic.dist
- python310Packages.wordfreq
- python310Packages.wordfreq.dist
- python311Packages.fugashi
- python311Packages.fugashi.dist
- python311Packages.ipadic
- python311Packages.ipadic.dist
- python311Packages.mecab-python3
- python311Packages.mecab-python3.dist
- python311Packages.unidic
- python311Packages.unidic.dist
- python311Packages.wordfreq
- python311Packages.wordfreq.dist
- tts
- tts.dist

---

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [ ] executables tested on x86_64-linux
  - nixos test works though
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [ ] source is fetched using the appropriate function
  - see suggestion
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored
