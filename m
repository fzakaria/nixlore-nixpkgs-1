From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_babl:_0.1.106_=E2=86=92_0.1.108?=
Date: Sun, 25 Feb 2024 21:27:03 +0000
Message-ID: <290700.rc1501900957@nixpkgs.nixlore.dev>
In-Reply-To: <290700.rc1501258112@nixpkgs.nixlore.dev>
References: <290700@nixpkgs.nixlore.dev> <290700.rc1501258112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290700#discussion_r1501900957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/babl/default.nix b/pkgs/development/libraries/babl/default.nix

No, we are moving `share/gir-1.0` to `$dev`. So `${datadir}/gir-1.0` needs to be replaced.
