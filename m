From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: 0.2.0 -> 0.4.3
Date: Thu, 03 Jul 2025 17:03:23 +0000
Message-ID: <422148.rc2183279027@nixpkgs.nixlore.dev>
In-Reply-To: <422148.patch.f508bb0f9f23@nixpkgs.nixlore.dev>
References: <422148@nixpkgs.nixlore.dev> <422148.patch.f508bb0f9f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422148#discussion_r2183279027
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -5,36 +5,30 @@
> [...]
> +  version = "0.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "mahyarmirrashed";
>      repo = "jdd";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-uyccIqQL3uZaq0t/tEZbSf67Hr6KxcGCljE33GTs/fI=";
> +    tag = "v${version}";

This either
