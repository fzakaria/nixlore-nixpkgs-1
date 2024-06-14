From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] moonlight-qt: 5.0.1 -> 6.0.1, and other enhancements
Date: Fri, 14 Jun 2024 11:58:30 +0000
Message-ID: <319743.rc1639715437@nixpkgs.nixlore.dev>
In-Reply-To: <319743.rc1639478743@nixpkgs.nixlore.dev>
References: <319743@nixpkgs.nixlore.dev> <319743.rc1639478743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319743#discussion_r1639715437
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
> @@ -0,0 +1,112 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  darwin,
> +  overrideSDK,
> +  libsForQt5,

I've tried qt6, but encounter the same problem as https://github.com/NixOS/nixpkgs/pull/252446/checks?check_run_id=18159712763

It seems qmake look for the wrong path for qmlcachegen.
