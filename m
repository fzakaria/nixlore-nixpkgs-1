From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: reformat, 11.0.3 -> 11.1.1
Date: Sun, 23 Jun 2024 12:51:41 +0000
Message-ID: <321670.rc1650069076@nixpkgs.nixlore.dev>
In-Reply-To: <321670.rc1650062234@nixpkgs.nixlore.dev>
References: <321670@nixpkgs.nixlore.dev> <321670.rc1650062234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321670#discussion_r1650069076
X-GitHub-Login: jchv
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

If we're tracking upstream recommendations closely I think we want to wait until 11.2/11.1.2. 11.1.1 still only recommends JDK17 and Gradle 7:

https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_11.1.1_build/README.md?plain=1#L49

I think 11.1.1 still complains about the Gradle files being incompatible with 8 though I could be misremembering.
