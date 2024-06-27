From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: bump patch releases
Date: Thu, 27 Jun 2024 20:02:59 +0000
Message-ID: <322886.rc1657749239@nixpkgs.nixlore.dev>
In-Reply-To: <322886.rc1657392006@nixpkgs.nixlore.dev>
References: <322886@nixpkgs.nixlore.dev> <322886.rc1657392006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322886#discussion_r1657749239
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -147,43 +147,43 @@ in lib.makeExtensible (self: ({
> [...]
> +    version = "2.23.1";
> +    hash = "sha256-US+UsPhFeYoJH0ncjERRtVD1U20JtVtjsG+xhZqr/nY=";
>      self_attribute_name = "nix_2_23";
>    };
>  
>    git = common rec {
> -    version = "2.23.0";
> +    version = "2.23.1";

Yeah wat. Sorry
