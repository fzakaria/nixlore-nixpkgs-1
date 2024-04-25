From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.gremlinpython: 3.6.4 -> 3.7.1
Date: Thu, 25 Apr 2024 19:48:22 +0000
Message-ID: <304080.rc1580044993@nixpkgs.nixlore.dev>
In-Reply-To: <304080.patch.0fa62a0a4ebc@nixpkgs.nixlore.dev>
References: <304080@nixpkgs.nixlore.dev> <304080.patch.0fa62a0a4ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304080#discussion_r1580044993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
> @@ -66,13 +68,26 @@ buildPythonPackage rec {
>    disabledTestPaths = [

We should switch that over to pytestCheckHook
