From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Thu, 19 Oct 2023 20:27:07 +0000
Message-ID: <261889.rc1366075764@nixpkgs.nixlore.dev>
In-Reply-To: <261889.patch.e3ae3bc2edc1@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev> <261889.patch.e3ae3bc2edc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#discussion_r1366075764
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncat/package.nix b/pkgs/by-name/sy/syncat/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, rustPlatform, fetchFromGitHub, openssl, libgit2, pkg-config }:

Very nitty, but these should be ordered by usage (last point): https://nixos.org/manual/nixpkgs/stable/#sec-syntax
