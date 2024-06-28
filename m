From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 03:23:17 +0000
Message-ID: <272380.rc1658086017@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428621896@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428621896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1658086017
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jadx/default.nix b/pkgs/tools/security/jadx/default.nix
> @@ -16,97 +15,30 @@ let
>    pname = "jadx";
>    version = "1.4.7";
>  
> +in stdenv.mkDerivation (finalAttrs: {
> +  inherit pname version;

can't be done as pname and version are used later
