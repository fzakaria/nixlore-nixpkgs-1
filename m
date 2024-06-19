From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Wed, 19 Jun 2024 12:51:21 +0000
Message-ID: <321015.rc1646152250@nixpkgs.nixlore.dev>
In-Reply-To: <321015.patch.b9d225182c39@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev> <321015.patch.b9d225182c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#discussion_r1646152250
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +, vulkan-headers
> +, x264
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "envision";
> +  version = "unstable-2024-06-16";

If there isn't a version in upstream, it should be `0-unstable-2024-06-16`.
