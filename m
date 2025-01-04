From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.google-api-core: 2.20.0 -> 2.24.0
Date: Sat, 04 Jan 2025 22:26:36 +0000
Message-ID: <370975.rc1903161431@nixpkgs.nixlore.dev>
In-Reply-To: <370975.patch.cf655a5c29fd@nixpkgs.nixlore.dev>
References: <370975@nixpkgs.nixlore.dev> <370975.patch.cf655a5c29fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370975#discussion_r1903161431
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-api-core/default.nix b/pkgs/development/python-modules/google-api-core/default.nix
> @@ -28,12 +28,12 @@ buildPythonPackage rec {
>      owner = "googleapis";
>      repo = "python-api-core";
>      rev = "v${version}";

Looks like that this way not picked-up by the tree-wide change to `tag`.
