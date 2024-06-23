From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: reformat, 11.0.3 -> 11.1.1
Date: Sun, 23 Jun 2024 12:17:04 +0000
Message-ID: <321670.rc1650062234@nixpkgs.nixlore.dev>
In-Reply-To: <321670.patch.adaf51e750c2@nixpkgs.nixlore.dev>
References: <321670@nixpkgs.nixlore.dev> <321670.patch.adaf51e750c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321670#discussion_r1650062234
X-GitHub-Login: vringar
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

https://github.com/NationalSecurityAgency/ghidra/blob/5ab72bf4f254773b12c3c9566d14c42e5eb2495f/README.md?plain=1#L49-L50

We should probably also update to JDK 21 and Gradle 8.5+
