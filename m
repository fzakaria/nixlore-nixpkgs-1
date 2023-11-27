From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring-pass: init at 0.9.2
Date: Mon, 27 Nov 2023 14:10:50 +0000
Message-ID: <269409.rc1406219554@nixpkgs.nixlore.dev>
In-Reply-To: <269409.rc1405566329@nixpkgs.nixlore.dev>
References: <269409@nixpkgs.nixlore.dev> <269409.rc1405566329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269409#discussion_r1406219554
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, poetry-core
> +, pythonOlder
> +}:
> +let
> +  pname = "keyring-pass";
> +  version = "0.8.1";
> +  module_name = builtins.replaceStrings [ "-" ] [ "_" ] pname;
> +in

isn't `rec` kind of hard to follow antipattern?
