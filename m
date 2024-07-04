From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] moonlight-qt: 5.0.1 -> 6.0.1, and other enhancements
Date: Thu, 04 Jul 2024 19:49:27 +0000
Message-ID: <319743.rc1666030807@nixpkgs.nixlore.dev>
In-Reply-To: <319743.rc1639478743@nixpkgs.nixlore.dev>
References: <319743@nixpkgs.nixlore.dev> <319743.rc1639478743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319743#discussion_r1666030807
X-GitHub-Login: SuperSandro2000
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

That's an upstream issue most likely
