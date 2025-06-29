From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 29 Jun 2025 10:17:00 +0000
Message-ID: <418925.rc2173703110@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2173524968@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2173524968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2173703110
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix

Yeah, seems like because python packages have a custom `callPackage` they aren't moving yet

https://github.com/NixOS/nixpkgs/blob/2ac2ae76dfd241b7c2e212c6200268e9f8237b63/pkgs/README.md?plain=1#L165-L167
