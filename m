From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.libbs: init at 2.8.0
Date: Sun, 16 Feb 2025 21:51:16 +0000
Message-ID: <369305.rc1957422542@nixpkgs.nixlore.dev>
In-Reply-To: <369305.patch.f8f303279a6d@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev> <369305.patch.f8f303279a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305#discussion_r1957422542
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ghidra-bridge/default.nix b/pkgs/development/python-modules/ghidra-bridge/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  dependencies = [ jfx-bridge ];
> +
> +  pythonImportsCheck = [ "ghidra_bridge" ];
> +
> +  meta = {
> +    description = "Python 3 bridge to Ghidra's Python scripting";
> +    homepage = "https://github.com/justfoxing/ghidra_bridge";

add changelog
