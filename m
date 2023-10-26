From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bambi: 0.12.0 -> 0.13.0
Date: Thu, 26 Oct 2023 13:29:57 +0000
Message-ID: <263287.rc1373181650@nixpkgs.nixlore.dev>
In-Reply-To: <263287.patch.12431c656f5d@nixpkgs.nixlore.dev>
References: <263287@nixpkgs.nixlore.dev> <263287.patch.12431c656f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263287#discussion_r1373181650
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
> @@ -36,10 +34,8 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [

Missing `graphviz` (which should be moved from `nativeCheckInputs` to here)
