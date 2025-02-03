From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 16:35:09 +0000
Message-ID: <378992.rc1939695016@nixpkgs.nixlore.dev>
In-Reply-To: <378992.patch.f4305e605c8a@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.patch.f4305e605c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1939695016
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

```suggestion
  version = "0-unstable-2025-02-02";
```
