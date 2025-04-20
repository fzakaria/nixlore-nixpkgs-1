From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eigen_3_4_0: init at 3.4.0, migrate eigen{,2,_3_4_0} to by-name
Date: Sun, 20 Apr 2025 01:01:18 +0000
Message-ID: <389101.rc2051610233@nixpkgs.nixlore.dev>
In-Reply-To: <389101.rc1990226404@nixpkgs.nixlore.dev>
References: <389101@nixpkgs.nixlore.dev> <389101.rc1990226404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389101#discussion_r2051610233
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigen_3_4_0/include-dir.patch b/pkgs/by-name/ei/eigen_3_4_0/include-dir.patch

I don't want to resort to `../..` reach around, as i find them to be brittle.

IMO the maintenance burden is far larger when two packages have to go though a common `generic.nix` as they diverge more and more. I trust the tarball compression to outdo any compression we do by hand trying to re-using code.
