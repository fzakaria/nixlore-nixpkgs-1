From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Wed, 26 Jun 2024 18:39:58 +0000
Message-ID: <322625.rc1655360885@nixpkgs.nixlore.dev>
In-Reply-To: <322625.patch.368f4c41f80c@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev> <322625.patch.368f4c41f80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1655360885
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haystack-ai/default.nix b/pkgs/development/python-modules/haystack-ai/default.nix
> @@ -1,11 +1,15 @@
> -{
> -  lib,
> -  buildPythonPackage,
> -  fetchFromGitHub,
> -  pythonRelaxDepsHook,
> +{ lib, buildPythonPackage, fetchPypi, pythonRelaxDepsHook,

Please format according to `nixfmt-rfc-style`
