From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 18:46:09 +0000
Message-ID: <378992.rc1939864214@nixpkgs.nixlore.dev>
In-Reply-To: <378992.rc1939695016@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.rc1939695016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1939864214
X-GitHub-Login: samuela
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

`version = "unstable-YYYY-MM-DD";` is the norm. See https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20version%20%3D%20%22unstable&type=code
