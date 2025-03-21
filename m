From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] sfml: 2.5.1 -> 3.0.0
Date: Fri, 21 Mar 2025 17:56:31 +0000
Message-ID: <387764.rc2008064202@nixpkgs.nixlore.dev>
In-Reply-To: <387764.patch.c4be0be5f742@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev> <387764.patch.c4be0be5f742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764#discussion_r2008064202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix

I don't like that we are inheriting things from version 2. It could be in the future that we need to add workaround in the old version which are not relevant for version 3, and we don't want to degrade this package then.
