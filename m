From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: bump patch releases
Date: Thu, 27 Jun 2024 15:53:35 +0000
Message-ID: <322886.rc1657392006@nixpkgs.nixlore.dev>
In-Reply-To: <322886.patch.144ac0d7fc16@nixpkgs.nixlore.dev>
References: <322886@nixpkgs.nixlore.dev> <322886.patch.144ac0d7fc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322886#discussion_r1657392006
X-GitHub-Login: vcunat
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

You changed `version` but not `rev` and `hash`?
