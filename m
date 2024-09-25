From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Wed, 25 Sep 2024 05:35:46 +0000
Message-ID: <344325.rc1774527332@nixpkgs.nixlore.dev>
In-Reply-To: <344325.patch.5b41d6257f5c@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev> <344325.patch.5b41d6257f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#discussion_r1774527332
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix

Please revert the changes on buildGoPackage, which is deprecated and will be removed shortly after the 24.11 branch off.
