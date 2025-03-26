From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 26 Mar 2025 10:42:00 +0000
Message-ID: <393359.c2753971502@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2753971502
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for [Reproducible Builds](https://reproducible.nixos.org), we're [on track](https://github.com/orgs/nixos/projects/30) for the minimal ISO to be bit-by-bit reproducible again (with [one remaining issue in the unmaintained jemalloc package](https://github.com/NixOS/nixpkgs/issues/380852) and one fix already in the [staging pipeline](https://nixpk.gs/pr-tracker.html?pr=384987)).

It would be awesome to also reproduce the Graphical ISO, but it doesn't seem likely we'll hit that milestone for this release yet - join us on Matrix at [#reproducible-builds:nixos.org](https://matrix.to/#/#reproducible-builds:nixos.org) 😄
