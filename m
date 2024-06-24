From: "myyra" <myyra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: reformat, 11.0.3 -> 11.1.1
Date: Mon, 24 Jun 2024 07:32:52 +0000
Message-ID: <321670.rc1650491552@nixpkgs.nixlore.dev>
In-Reply-To: <321670.rc1650062234@nixpkgs.nixlore.dev>
References: <321670@nixpkgs.nixlore.dev> <321670.rc1650062234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321670#discussion_r1650491552
X-GitHub-Login: myyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -1,33 +1,35 @@
> -{ stdenv
> -, fetchFromGitHub
> -, lib
> -, callPackage
> -, gradle_7
> -, perl
> -, makeBinaryWrapper
> -, openjdk17

Having just built 11.1.1 for myself, I can confirm it does.
