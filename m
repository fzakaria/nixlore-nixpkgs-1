From: "iivusly" <iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisky: init at 2.3.2
Date: Fri, 06 Jun 2025 17:38:58 +0000
Message-ID: <326659.rc2132603169@nixpkgs.nixlore.dev>
In-Reply-To: <326659.rc1921602606@nixpkgs.nixlore.dev>
References: <326659@nixpkgs.nixlore.dev> <326659.rc1921602606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326659#discussion_r2132603169
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisky/package.nix b/pkgs/by-name/wh/whisky/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    url = "https://github.com/IsaacMarovitz/Whisky/releases/download/v${finalAttrs.version}/Whisky.zip";
> +    hash = "sha256-rA2z3/So54KkXGc3CpF4m46ImL/SokSPxHmmXP0bfcY=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  sourceRoot = ".";

sourceRoot is required because of the filesystem in the dmg, removed dontConfigure and dontBuild
