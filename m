From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Mon, 06 Oct 2025 16:22:29 +0000
Message-ID: <409010.rc2407293330@nixpkgs.nixlore.dev>
In-Reply-To: <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev> <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#discussion_r2407293330
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix

My memory from https://github.com/NixOS/nixpkgs/pull/414769 is that there's an equivalent change needed in `pkgs/build-support/fetchurl/booter.nix` and minimal-bootstrap for any change in `pkgs/build-support/fetchurl/default.nix`.
