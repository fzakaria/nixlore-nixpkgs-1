From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Tue, 11 Feb 2025 12:10:59 +0000
Message-ID: <378992.rc1950730944@nixpkgs.nixlore.dev>
In-Reply-To: <378992.rc1939695016@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.rc1939695016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1950730944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rumps/default.nix b/pkgs/development/python-modules/rumps/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  pyobjc-framework-Cocoa,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rumps";
> +  version = "unstable-2025-02-02";

No, it is the old norm. Please read the contributing guide.
