From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: fix cross-compilation issues
Date: Mon, 18 Aug 2025 18:42:38 +0000
Message-ID: <423545.c3198010832@nixpkgs.nixlore.dev>
In-Reply-To: <423545@nixpkgs.nixlore.dev>
References: <423545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423545#issuecomment-3198010832
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was the build actually fixed here or did it break again

`pkgsCross.aarch64-multiplatform.brltty`

```
checking for pkg-config... no
configure: error: pkg-config not found
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash PYTHON_PREFIX=\$\(out\) SYSTEMD_UNITS_DIRECTORY=\$\(out\)/lib/systemd/system SYSTEMD_USERS_DIRECTORY=\$\(out\)/lib/sysusers.d SYSTEMD_FILES_DIRECTORY=\$\(out\)/lib/tmpfiles.d UDEV_PARENT_LOCATION=\$\(>
common.mk:24: forbuild.mk: No such file or directory
make: *** No rule to make target 'forbuild.mk'.  Stop.
```
