From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Fri, 01 Nov 2024 10:53:35 +0000
Message-ID: <345260.rc1825695547@nixpkgs.nixlore.dev>
In-Reply-To: <345260.rc1792148877@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev> <345260.rc1792148877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#discussion_r1825695547
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix

Found a note for `by-name` and overrides, that suggests the style in `xxx-packages.nix` would be preferred, especially because of (breaking) overriding: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults
