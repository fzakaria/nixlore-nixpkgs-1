From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: 0.9.1 -> 0.10.0
Date: Thu, 03 Dec 2026 16:47:50 +0000
Message-ID: <588102.rc4788128865@nixpkgs.nixlore.dev>
In-Reply-To: <588102.patch.b5c64218100d@nixpkgs.nixlore.dev>
References: <588102@nixpkgs.nixlore.dev> <588102.patch.b5c64218100d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588102#discussion_r4788128865
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203164750.QTFmDUkXP2kW1TBs2eJE_lcG_z4NHdHdvsYYoSprPHg@z>

> diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
> @@ -64,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Daiger=true"
>  
>      (lib.strings.mesonEnable "testing" finalAttrs.finalPackage.doCheck)
> +
> +    "-Dmimalloc=disabled"

please document why
