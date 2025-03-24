From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zulip:_5.11.1_=E2=86=92_5.12.0?=
Date: Mon, 24 Mar 2025 15:54:55 +0000
Message-ID: <390714.rc2010464862@nixpkgs.nixlore.dev>
In-Reply-To: <390714.rc1999727707@nixpkgs.nixlore.dev>
References: <390714@nixpkgs.nixlore.dev> <390714.rc1999727707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390714#discussion_r2010464862
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
> @@ -1,24 +1,25 @@
>  { lib
>  , fetchFromGitHub
>  , buildNpmPackage
> -, electron_32
> +, python3
> +, electron

The `electron_35` PR is now merged into `master`.
