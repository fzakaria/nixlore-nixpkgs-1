From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Wed, 23 Apr 2025 06:15:49 +0000
Message-ID: <400644.rc2055321893@nixpkgs.nixlore.dev>
In-Reply-To: <400644.patch.70c1259f96f8@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev> <400644.patch.70c1259f96f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#discussion_r2055321893
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
> @@ -78,15 +79,19 @@ buildPythonPackage rec {
>  
>    _darwinAllowLocalNetworking = true;

I think this should be `__darwinAllowLocalNetworking`, but it not works too...
