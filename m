From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin{-web}: 10.10.0 -> 10.10.1
Date: Tue, 05 Nov 2024 21:28:02 +0000
Message-ID: <353836.rc1830025485@nixpkgs.nixlore.dev>
In-Reply-To: <353836.patch.8285855799ac@nixpkgs.nixlore.dev>
References: <353836@nixpkgs.nixlore.dev> <353836.patch.8285855799ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353836#discussion_r1830025485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
> @@ -4,7 +4,6 @@
>    overrideSDK,
>    fetchFromGitHub,
>    buildNpmPackage,
> -  jellyfin,

Oops I accidentally removed `assert version == jellyfin.version;` in https://github.com/NixOS/nixpkgs/pull/351966/files#diff-627fe354cb06fef65417ca768bd1a60e83edfa7b20551aed65a3a0d4facd6452L33. Maybe we should add it back?
