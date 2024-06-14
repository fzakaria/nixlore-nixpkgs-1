From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] moonlight-qt: 5.0.1 -> 6.0.1, and other enhancements
Date: Fri, 14 Jun 2024 08:34:31 +0000
Message-ID: <319743.rc1639478743@nixpkgs.nixlore.dev>
In-Reply-To: <319743.patch.f3cf3042b94f@nixpkgs.nixlore.dev>
References: <319743@nixpkgs.nixlore.dev> <319743.patch.f3cf3042b94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319743#discussion_r1639478743
X-GitHub-Login: Tungsten842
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

It seems that they ship with qt6 by default almost everywhere, can we use it as well?
