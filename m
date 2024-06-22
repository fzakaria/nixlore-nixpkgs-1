From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papers: 45.0-unstable-2024-03-27 -> 46.2
Date: Sat, 22 Jun 2024 17:04:42 +0000
Message-ID: <320100.rc1649746224@nixpkgs.nixlore.dev>
In-Reply-To: <320100.rc1649616713@nixpkgs.nixlore.dev>
References: <320100@nixpkgs.nixlore.dev> <320100.rc1649616713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320100#discussion_r1649746224
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix

Added `gnome.nautilus` to `buildInputs` and it seems to have built properly, though I can't test the extension myself.
