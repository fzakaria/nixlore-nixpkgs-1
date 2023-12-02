From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ytree: 2.05 -> 2.06
Date: Sat, 02 Dec 2023 20:31:00 +0000
Message-ID: <271469.rc1412866521@nixpkgs.nixlore.dev>
In-Reply-To: <271469.patch.e6ab988be0c1@nixpkgs.nixlore.dev>
References: <271469@nixpkgs.nixlore.dev> <271469.patch.e6ab988be0c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271469#discussion_r1412866521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytree/package.nix b/pkgs/by-name/yt/ytree/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    url = "https://han.de/~werner/ytree-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-QRqI779ZnnytVUC7A7Zt0zyWexRwBnp+CVQcNvnvWeY=";
> +  };
> +
> +  patches = [
> +    # Two fixups (because diff files can't be smaller):
> +    # - Create PREFIX instead of using DESTDIR
> +    # - use gzip without timestamp, to improve reproducibility

Would be nice if we could upstream this
