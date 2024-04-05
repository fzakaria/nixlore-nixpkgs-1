From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy: clean up and misc fixes
Date: Fri, 05 Apr 2024 20:47:52 +0000
Message-ID: <301895.rc1554282178@nixpkgs.nixlore.dev>
In-Reply-To: <301895.patch.c1b2e9f22fb4@nixpkgs.nixlore.dev>
References: <301895@nixpkgs.nixlore.dev> <301895.patch.c1b2e9f22fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301895#discussion_r1554282178
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy/default.nix b/pkgs/applications/audio/cozy/default.nix
> @@ -1,52 +1,43 @@
> [...]
>  
>  python3Packages.buildPythonApplication rec {
> -
> -  format = "other"; # no setup.py
> -
>    pname = "cozy";
>    version = "1.3.0";
> +  pyproject = false; # no setup.py

This comment looks outdated.
