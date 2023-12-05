From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: weekly.2023.44 -> 0.4.3
Date: Tue, 05 Dec 2023 19:08:08 +0000
Message-ID: <272219.rc1416163065@nixpkgs.nixlore.dev>
In-Reply-To: <272219.rc1415628038@nixpkgs.nixlore.dev>
References: <272219@nixpkgs.nixlore.dev> <272219.rc1415628038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272219#discussion_r1416163065
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -1,20 +1,20 @@
> [...]
>      #include <sys/types.h>
>      #include <sys/ptrace.h>
>    '';
>    # Required for bootstrap.
>    vc = stdenv.mkDerivation {
>      pname = "v.c";
> -    version = "unstable-2023-10-30";
> +    version = "unstable-2023-12-04";

> I haven't dabbled in vlang for a while. Is it possible to find and pin the exact commit for this to keep complete compatibility with the release version? I don't think we should use just whatever the latest git version is if possible.

Good call. v.c. is basically the v code auto-ported to C (for bootsrapping), so it should be set to the same version. I've changed it to the correct commit.
