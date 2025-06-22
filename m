From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efile: init at 0.3.1
Date: Sun, 22 Jun 2025 07:57:29 +0000
Message-ID: <418921.rc2160256189@nixpkgs.nixlore.dev>
In-Reply-To: <418921.patch.7963fa5b1068@nixpkgs.nixlore.dev>
References: <418921@nixpkgs.nixlore.dev> <418921.patch.7963fa5b1068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418921#discussion_r2160256189
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efile/package.nix b/pkgs/by-name/ef/efile/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    tag = "${version}";
> +    hash = "sha256-qAPzGw+DQ1uKmZxCaZZSvcf59k5AsxHyXs339q2J2OU=";
> +  };
> +
> +  vendorHash = "sha256-X/LCfIWlnCrNvgAdHED83Eppz2SLS9kvFdFsOuRGSZs=";
> +
> +  meta = {
> +    description = "A cli tool for simple encryption of files";

Please read pkgs/README.md and check the box.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> Not start with the definite or an indefinite article
