From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paretosecurity: 0.0.91 -> 0.0.96
Date: Wed, 26 Mar 2025 18:32:31 +0000
Message-ID: <393366.rc2014792834@nixpkgs.nixlore.dev>
In-Reply-To: <393366.patch.6aaeae81aecd@nixpkgs.nixlore.dev>
References: <393366@nixpkgs.nixlore.dev> <393366.patch.6aaeae81aecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393366#discussion_r2014792834
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
> @@ -9,29 +9,42 @@
> [...]
>  
> -  vendorHash = "sha256-kGrYoN0dGcSuQW47Y4LUFdHQYAoY74NOM1LLPdhmLhc=";
> +  vendorHash = "sha256-O/OF3Y6HiiikMxf657k9eIM7UfkicIImAUxVVf/TgR8=";
>    proxyVendor = true;
>  
> -  subPackages = [
> -    "cmd/paretosecurity"
> -  ];

This causes all Go tests to be run.
