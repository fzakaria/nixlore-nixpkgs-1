From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdns: 2024-04-09-unstable -> 2.0.0
Date: Tue, 04 Feb 2025 13:34:10 +0000
Message-ID: <379184.rc1941181369@nixpkgs.nixlore.dev>
In-Reply-To: <379184.patch.c1546ffe9b58@nixpkgs.nixlore.dev>
References: <379184@nixpkgs.nixlore.dev> <379184.patch.c1546ffe9b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379184#discussion_r1941181369
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zd/zdns/package.nix b/pkgs/by-name/zd/zdns/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ypjUJbTQ0ntLXNRiA96BqDn/SgcbjVe9dd9zmmSqAic=";
>    };
>  
> -  vendorHash = "sha256-daMPk1TKrUXXqCb4WVkrUIJsBL7uzXLJnxWNbHQ/Im4=";
> +  vendorHash = "sha256-Q7W+G/yA/EvHqvDUl3T5BoP+K5ZTcLFLSaWw4TPMH2U=";
>  
>    meta = with lib; {

get rid of with lib; while we're at it
