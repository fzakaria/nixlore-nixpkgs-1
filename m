From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel, bazel_7: move to pkgs/by-name/ba/
Date: Sat, 06 Sep 2025 09:52:22 +0000
Message-ID: <375056.rc2326742205@nixpkgs.nixlore.dev>
In-Reply-To: <375056.patch.036ae348e331@nixpkgs.nixlore.dev>
References: <375056@nixpkgs.nixlore.dev> <375056.patch.036ae348e331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375056#discussion_r2326742205
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -337,7 +337,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
>  /pkgs/development/compilers/idris2 @mattpolzin
>  
>  # Bazel
> -/pkgs/development/tools/build-managers/bazel @Profpatsch
> +/pkgs/by-name/ba/bazel_7 @Profpatsch

You can add yourself too @boltzmannrain as I see you support Bazel a lot in Nixpkgs. CC also @layus
