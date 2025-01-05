From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Sun, 05 Jan 2025 12:02:33 +0000
Message-ID: <362462.rc1903256537@nixpkgs.nixlore.dev>
In-Reply-To: <362462.patch.12a146bfde5b@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.patch.12a146bfde5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1903256537
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -1,67 +1,33 @@
> [...]
> -    darwin.apple_sdk.frameworks.AppKit
> -  ];
> -
>    pythonImportsCheck = [ "frida" ];
>  
> -  passthru = {
> -    inherit devkit;
> -  };

What was the devkit used for before and why can we not expose this anymore? Seems like a change not related to the frida-python update to me.
