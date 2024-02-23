From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_babl:_0.1.106_=E2=86=92_0.1.108?=
Date: Fri, 23 Feb 2024 23:14:12 +0000
Message-ID: <290700.rc1501258112@nixpkgs.nixlore.dev>
In-Reply-To: <290700.patch.20db324f5383@nixpkgs.nixlore.dev>
References: <290700@nixpkgs.nixlore.dev> <290700.patch.20db324f5383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290700#discussion_r1501258112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/babl/default.nix b/pkgs/development/libraries/babl/default.nix

https://gitlab.gnome.org/GNOME/babl/-/commit/692ece4df21bf63de3b0277b4b8b97e76fff280d added `girdir` to `pkg-config` file but we are moving the `gir`s to dev output so we will need to patch the build script similarly to https://github.com/NixOS/nixpkgs/blob/93fa760066046491264a5e6fb8c82677f7b83b2f/pkgs/development/libraries/glib/split-dev-programs.patch#L35
