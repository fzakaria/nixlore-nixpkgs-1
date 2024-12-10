From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Tue, 10 Dec 2024 18:42:50 +0000
Message-ID: <344325.rc1878639600@nixpkgs.nixlore.dev>
In-Reply-To: <344325.rc1774527332@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev> <344325.rc1774527332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#discussion_r1878639600
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix

With https://github.com/NixOS/nixpkgs/pull/349478 merged, buildGoPackage is now gone.
