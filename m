From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add package tests
Date: Wed, 06 Mar 2024 15:09:44 +0000
Message-ID: <277530.rc1514654869@nixpkgs.nixlore.dev>
In-Reply-To: <277530.rc1513513870@nixpkgs.nixlore.dev>
References: <277530@nixpkgs.nixlore.dev> <277530.rc1513513870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277530#discussion_r1514654869
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -99,6 +108,22 @@ rec {
>          echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies
>        '';
>  
> +      passthru.tests = {

That seems to suggest that Gradle doesn’t work on macOS at all. Guess I’ll have to try to find a macOS to test with.
