From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geomag: init at 0.9.2015
Date: Fri, 17 May 2024 04:58:50 +0000
Message-ID: <312367.rc1604351518@nixpkgs.nixlore.dev>
In-Reply-To: <312367.patch.48b933589651@nixpkgs.nixlore.dev>
References: <312367@nixpkgs.nixlore.dev> <312367.patch.48b933589651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312367#discussion_r1604351518
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomag/default.nix b/pkgs/development/python-modules/geomag/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pytestCheckHook,
> +  pythonOlder,

This doesn't appear to be used
