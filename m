From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 27 Mar 2025 05:45:08 +0000
Message-ID: <393359.c2756762937@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2756762937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## GNOME

- [ ] Major bump in https://github.com/NixOS/nixpkgs/pull/386514, most changes still unreviewed (should be ready in time) but the DE builds except for gst-python, which breaks orca (screen reader). There has been several regressions in pygobject3, including breaking gst-python, might need to revert update of that.
- [ ] GIMP 3.0 https://github.com/NixOS/nixpkgs/pull/67576, needs minor changes, a Darwin fix, and a decision whether to keep GIMP 2.0 for the release (some plug-ins are incompatible with GIMP 3)
- [ ] Newly introduced socket activation needs review, especially how it interacts with Orca https://github.com/NixOS/nixpkgs/pull/375043
- [ ] Renaming of the option needs review https://github.com/NixOS/nixpkgs/pull/392804
- [ ] This needs testing https://github.com/NixOS/nixpkgs/pull/379731 (might need to leave it out of this release)

## Freedesktop

- [ ] https://github.com/NixOS/nixpkgs/pull/386170: dbus is severely outdated. The bump builds but still need to go through the upstream diff.
- [x] GStreamer bump should be ready to merge https://github.com/NixOS/nixpkgs/pull/390268
