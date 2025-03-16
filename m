From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftrace: init at 0.1.0
Date: Sun, 16 Mar 2025 22:16:25 +0000
Message-ID: <390439.rc1997747850@nixpkgs.nixlore.dev>
In-Reply-To: <390439.patch.229edc7e599f@nixpkgs.nixlore.dev>
References: <390439@nixpkgs.nixlore.dev> <390439.patch.229edc7e599f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390439#discussion_r1997747850
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nftrace/package.nix b/pkgs/by-name/nf/nftrace/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorHash = "sha256-UrsvUMdLWGX2QRFLxBLvMW1B5vZdcWI/lpyKiNAtA2o=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

add versionCheckHook
