From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 1.91.0 -> 1.97.0
Date: Thu, 17 Jul 2025 16:38:38 +0000
Message-ID: <420345.rc2213820453@nixpkgs.nixlore.dev>
In-Reply-To: <420345.patch.cc9af2c3bb01@nixpkgs.nixlore.dev>
References: <420345@nixpkgs.nixlore.dev> <420345.patch.cc9af2c3bb01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420345#discussion_r2213820453
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix

If you could do me a favor, we've been cleaning up older files:
1. Remove `pythonOlder` for anything < 3.11
2. In the `meta` block, remove `with lib;` and change `license` -> `lib.license` and `maintainers` to `lib.maintainers`.
