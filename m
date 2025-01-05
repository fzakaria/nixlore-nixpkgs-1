From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Sun, 05 Jan 2025 12:10:58 +0000
Message-ID: <362462.rc1903257991@nixpkgs.nixlore.dev>
In-Reply-To: <362462.rc1903255748@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.rc1903255748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1903257991
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -1,67 +1,33 @@
> [...]
> -
> -  propagatedBuildInputs = [ typing-extensions ];
> -
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    darwin.apple_sdk.frameworks.AppKit
> -  ];
> -
>    pythonImportsCheck = [ "frida" ];

There is one other place that has import checks for a `_` import, so I see no harm in doing that. It should have been added in the latest commit :)
