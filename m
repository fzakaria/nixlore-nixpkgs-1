From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Wed, 10 Apr 2024 15:40:41 +0000
Message-ID: <302138.c2047887444@nixpkgs.nixlore.dev>
In-Reply-To: <302138@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#issuecomment-2047887444
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ubootOrangePi5` has a FIXME, a setting in `extraConfig` should be removed (pushed an additional commit doing this).

I tested all aarch64 and armv7l builds in `pkgs/misc/uboot/default.nix`, and they all succeed :tada:
