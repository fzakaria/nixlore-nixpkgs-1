From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Mon, 14 Oct 2024 22:53:13 +0000
Message-ID: <348639.rc1800207736@nixpkgs.nixlore.dev>
In-Reply-To: <348639.patch.b7a9da6a9131@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev> <348639.patch.b7a9da6a9131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#discussion_r1800207736
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
> @@ -0,0 +1,44 @@
> +{ lib, stdenv, fetchFromGitHub, nix-update-script, go, }:

format this file with nixfmt-rfc-style. you need to run the nixfmt from within the devshell
