From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: fix build on gradle 8.12
Date: Sat, 18 Jan 2025 03:41:14 +0000
Message-ID: <374706.rc1920942805@nixpkgs.nixlore.dev>
In-Reply-To: <374706.rc1920940182@nixpkgs.nixlore.dev>
References: <374706@nixpkgs.nixlore.dev> <374706.rc1920940182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374706#discussion_r1920942805
X-GitHub-Login: jchv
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

Yep, that was my reasoning. I probably would've already linked if there was a PR associated but didn't bother since all I could find was a commit. That said, I added a link to the commit anyways now.
