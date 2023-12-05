From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xe-guest-utilities: 7.30.0 to 8.3.1
Date: Tue, 05 Dec 2023 20:09:32 +0000
Message-ID: <271550.rc1416223596@nixpkgs.nixlore.dev>
In-Reply-To: <271550.rc1414719850@nixpkgs.nixlore.dev>
References: <271550@nixpkgs.nixlore.dev> <271550.rc1414719850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271550#discussion_r1416223596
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

Then we keep it
