From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Thu, 08 Feb 2024 13:39:18 +0000
Message-ID: <285505.rc1482991983@nixpkgs.nixlore.dev>
In-Reply-To: <285505.patch.3720ce9c3eda@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev> <285505.patch.3720ce9c3eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#discussion_r1482991983
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xrootd/default.nix b/pkgs/development/python-modules/xrootd/default.nix

> failed: error: cycle detected in build of

One way to approach this is to use `remove-references-to` and then grep (incl. binaries) for `eeeeeeeeee` after the build
