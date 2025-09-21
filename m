From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxydetox: init at 0.12.0
Date: Sun, 21 Sep 2025 10:55:51 +0000
Message-ID: <409479.rc2366174751@nixpkgs.nixlore.dev>
In-Reply-To: <409479.patch.339dee5d8bc5@nixpkgs.nixlore.dev>
References: <409479@nixpkgs.nixlore.dev> <409479.patch.339dee5d8bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409479#discussion_r2366174751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxydetox/package.nix b/pkgs/by-name/pr/proxydetox/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildFeatures = lib.optional with-negotiate "negotiate";
> +
> +  # To build libgssapi-sys
> +  env.LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;
> +
> +  meta = {
> +    description = ''

see https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
