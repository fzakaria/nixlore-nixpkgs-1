From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2rayn: 7.4.1 -> 7.6.2
Date: Fri, 03 Jan 2025 01:32:03 +0000
Message-ID: <367858.rc1901409029@nixpkgs.nixlore.dev>
In-Reply-To: <367858.patch.e5fb9fdcfd2f@nixpkgs.nixlore.dev>
References: <367858@nixpkgs.nixlore.dev> <367858.patch.e5fb9fdcfd2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367858#discussion_r1901409029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
> @@ -11,33 +11,39 @@
> [...]
> +    hash = "sha256-IDFhFYI7zju7O2FPUUjDVhrYOZ6QRZSVLXPlDFMr87w=";
>    };
>  
>    projectFile = "v2rayN/v2rayN.Desktop/v2rayN.Desktop.csproj";
>  
>    nugetDeps = ./deps.json;
>  
> +  passthru.updateScript = ./update.sh;

passthru should always be right before meta
