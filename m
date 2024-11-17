From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apted: init at 1.0.3
Date: Sun, 17 Nov 2024 22:00:47 +0000
Message-ID: <277506.rc1845663327@nixpkgs.nixlore.dev>
In-Reply-To: <277506.patch.ae71e676abea@nixpkgs.nixlore.dev>
References: <277506@nixpkgs.nixlore.dev> <277506.patch.ae71e676abea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277506#discussion_r1845663327
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apted/default.nix b/pkgs/development/python-modules/apted/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, unittestCheckHook }:

Please format with the new formatter.
