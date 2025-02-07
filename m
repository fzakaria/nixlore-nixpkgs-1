From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: 11.2.1 -> 11.3
Date: Fri, 07 Feb 2025 07:05:03 +0000
Message-ID: <379937.rc1946047424@nixpkgs.nixlore.dev>
In-Reply-To: <379937.patch.745feb584b52@nixpkgs.nixlore.dev>
References: <379937@nixpkgs.nixlore.dev> <379937.patch.745feb584b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379937#discussion_r1946047424
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -52,10 +52,6 @@ let
>  
>      # Remove build dates from output filenames for easier reference
>      ./0003-Remove-build-datestamp.patch
> -
> -    # Fix build on Gradle 8.12
> -    # Upstream: https://github.com/NationalSecurityAgency/ghidra/commit/20285e267d110cfa585676dfd40804a59031598b
> -    ./0004-Fix-build-on-Gradle-8.12.patch

Would you please delete this file too
