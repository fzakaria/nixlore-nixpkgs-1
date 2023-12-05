From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xe-guest-utilities: 7.30.0 to 8.3.1
Date: Tue, 05 Dec 2023 01:11:58 +0000
Message-ID: <271550.rc1414719850@nixpkgs.nixlore.dev>
In-Reply-To: <271550.patch.2d4bf73bb3d6@nixpkgs.nixlore.dev>
References: <271550@nixpkgs.nixlore.dev> <271550.patch.2d4bf73bb3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271550#discussion_r1414719850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -6,16 +6,17 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-gMb8QIUg8t0SiTtUzqeh4XM5hHgCXuf5KlV3OeoU0LI=";
> +    hash = "sha256-d0WdezcT44ExeHSnoJ3Dn0u/IRlhWreOZPSVw6Q1h/w=";
>    };
>  
> -  vendorHash = "sha256-zhpDvo8iujE426/gxJY+Pqfv99vLNKHqyMQbbXIKodY=";
> +  deleteVendor = true;
> +  vendorHash = "sha256-X/BI+ZhoqCGCmJfccyEBVgZc70aRTp3rL5j+rBWG5fE=";

Did you try setting vendorHash to null and did not work? Then we just keep it as is. If that turns out to work, we use that.
