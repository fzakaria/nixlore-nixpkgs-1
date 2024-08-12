From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Mon, 12 Aug 2024 09:56:45 +0000
Message-ID: <333660.c2283548698@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2283548698
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here’s an approximate list of true regressions vs. `nixos-unstable`:

```
apacheHttpdPackages.mod_tile
cargo-generate
cargo-update
charmcraft
gex
git-annex-metadata-gui
git-mit
gitfs
gitg
gitless
gnome-builder
gscan2pdf
guile-git
guix
horizon-eda
hydra_unstable
jujutsu
kicad-testing-small
kicad-unstable-small
libgit2-glib
mercurialFull
pantheon-tweaks
pantheon.elementary-code
pantheon.elementary-files
portmod
powerline
python311Packages.git-annex-adapter
python311Packages.gto
python311Packages.powerline
python311Packages.pygit2
python311Packages.qtile-extras
python311Packages.scmrepo
python312Packages.git-annex-adapter
python312Packages.gto
python312Packages.pygit2
python312Packages.qtile-extras
python312Packages.scmrepo
snapcraft
sourcehut.gitsrht
sourcehut.listssrht
sourcehut.mansrht
turtle
vala-language-server
```

And an approximate list of root cause regressions (i.e., regressions that don’t seem to be because of depending on another regression):

```
apacheHttpdPackages.mod_tile
cargo-generate
cargo-update
gex
git-mit
gscan2pdf
guile-git
horizon-eda
hydra_unstable
jujutsu
libgit2-glib
portmod
python311Packages.pygit2
python311Packages.qtile-extras
python312Packages.pygit2
python312Packages.qtile-extras
```

Looks quite manageable for the next staging cycle.
