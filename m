From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6: fix builds by using python311
Date: Wed, 03 Jul 2024 14:54:41 +0000
Message-ID: <324235.rc1664337263@nixpkgs.nixlore.dev>
In-Reply-To: <324235.rc1664096146@nixpkgs.nixlore.dev>
References: <324235@nixpkgs.nixlore.dev> <324235.rc1664096146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324235#discussion_r1664337263
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
> @@ -4,7 +4,7 @@
>  , symlinkJoin
>  , fetchFromGitHub
>  , cudaPackages
> -, python3Packages

> I would recommend to overwrite python3Packages with python311Packages in this file, instead of every other file.

I was thinking about it, but it turned out to be a bit harder then running a `sed` command, because there is no `newScope` in this file.. I'm open to suggestions though.
