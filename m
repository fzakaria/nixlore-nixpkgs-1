From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: fix build on gradle 8.12
Date: Sat, 18 Jan 2025 03:27:34 +0000
Message-ID: <374706.rc1920940182@nixpkgs.nixlore.dev>
In-Reply-To: <374706.patch.8308da21f713@nixpkgs.nixlore.dev>
References: <374706@nixpkgs.nixlore.dev> <374706.patch.8308da21f713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374706#discussion_r1920940182
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -52,6 +52,9 @@ let
>  
>      # Remove build dates from output filenames for easier reference
>      ./0003-Remove-build-datestamp.patch
> +
> +    # Fix build on Gradle 8.12
> +    ./0004-Fix-build-on-Gradle-8.12.patch

As this patch is upstream, consider fetching instead of vendoring https://github.com/NationalSecurityAgency/ghidra/commit/20285e267d110cfa585676dfd40804a59031598b
