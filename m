From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcsh: 2.0.8 -> 2.0.10
Date: Sun, 22 Jun 2025 17:46:22 +0000
Message-ID: <417075.rc2160415741@nixpkgs.nixlore.dev>
In-Reply-To: <417075.patch.c249aba29ec8@nixpkgs.nixlore.dev>
References: <417075@nixpkgs.nixlore.dev> <417075.patch.c249aba29ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417075#discussion_r2160415741
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcsh/package.nix b/pkgs/by-name/vc/vcsh/package.nix
> @@ -2,24 +2,30 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
>      pkg-config
>      makeWrapper
> +    unzip
> +    automake
> +    autoconf

Can you sort this list please?
