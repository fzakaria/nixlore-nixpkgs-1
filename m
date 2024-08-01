From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: 2.24.3 -> 2.24.4
Date: Thu, 01 Aug 2024 23:46:57 +0000
Message-ID: <329816.r2214247416@nixpkgs.nixlore.dev>
In-Reply-To: <329816@nixpkgs.nixlore.dev>
References: <329816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329816#pullrequestreview-2214247416
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329816` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  2 packages failed to build:

- python312Packages.abjad
- python312Packages.abjad.dist

  18 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- clevis
- clevis.man
- denemo
- disorderfs
- rep (kakounePlugins.rep)
- lenmus
- lilypond
- lilypond-with-fonts
- luksmeta
- python311Packages.abjad
- python311Packages.abjad.dist
- solfege
- tang
- tang.man

`python312Packages.abjad` fails to build on `master` as well. In fact, the version currently on `master` appears to quite explicitly not support Python 3.12. That's not relevant to this PR, though.
> This is Abjad 3.19, which supports Python 3.10, 3.11.
