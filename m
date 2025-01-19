From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisky: init at 2.3.2
Date: Sun, 19 Jan 2025 17:50:49 +0000
Message-ID: <326659.rc1921602606@nixpkgs.nixlore.dev>
In-Reply-To: <326659.patch.837312f307b9@nixpkgs.nixlore.dev>
References: <326659@nixpkgs.nixlore.dev> <326659.patch.837312f307b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326659#discussion_r1921602606
X-GitHub-Login: GaetanLepage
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

Is that necessary ? I would say that its the default, no ?
