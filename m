From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zulip:_5.11.1_=E2=86=92_5.12.0?=
Date: Mon, 17 Mar 2025 21:53:43 +0000
Message-ID: <390714.rc1999727707@nixpkgs.nixlore.dev>
In-Reply-To: <390714.patch.b33c03d90441@nixpkgs.nixlore.dev>
References: <390714@nixpkgs.nixlore.dev> <390714.patch.b33c03d90441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390714#discussion_r1999727707
X-GitHub-Login: andersk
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

We need to pin a specific Electron major version: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445127278

Yes, `electron_35` is what I’m waiting for. I got a couple steps in to packaging that myself but not all the way through, and it looks like there’s more progress here now:

- #387294
