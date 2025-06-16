From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dput-ng: Add missing dependency python3Packages.distro-info, install required configuration files
Date: Mon, 16 Jun 2025 23:38:13 +0000
Message-ID: <417346.rc2151066500@nixpkgs.nixlore.dev>
In-Reply-To: <417346.rc2150984996@nixpkgs.nixlore.dev>
References: <417346@nixpkgs.nixlore.dev> <417346.rc2150984996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417346#discussion_r2151066500
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distro-info/default.nix b/pkgs/development/python-modules/distro-info/default.nix

Added tests. I had to switch from `fetchFromGitLab` to `fetchurl` to get a correct `SOURCE_DATE_EPOCH`, which the tests require.
